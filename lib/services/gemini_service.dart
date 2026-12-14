import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/course_model.dart';
import '../models/skill_match_result.dart';

class GeminiService {
  static const String _apiKey = String.fromEnvironment('GEMINI_API_KEY');

  // Highly available, fast models verified with this API key
  static const List<String> _models = [
    'gemini-flash-lite-latest',
    'gemini-3.5-flash-lite',
    'gemini-3.5-flash',
    'gemini-3.7-flash',
  ];

  GenerativeModel _getModel(String modelName) {
    return GenerativeModel(
      model: modelName,
      apiKey: _apiKey,
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        temperature: 0.2,
      ),
    );
  }

  /// Helper to generate content with automatic model fallback
  Future<String> _generateWithFallback(List<Part> parts) async {
    Object? lastError;
    for (final modelName in _models) {
      try {
        final model = _getModel(modelName);
        final response = await model.generateContent([Content.multi(parts)]);
        final text = response.text;
        if (text != null && text.trim().isNotEmpty) {
          debugPrint('Gemini response succeeded using model: $modelName');
          return text.trim();
        }
      } catch (e) {
        debugPrint('Gemini attempt failed on $modelName: $e');
        lastError = e;
      }
    }
    throw Exception('Gagal menghubungi Gemini AI: $lastError');
  }

  /// Builds a catalog description string of all available courses in Rimo
  String _buildCourseCatalogPrompt(List<CourseModel> courses) {
    final buffer = StringBuffer();
    buffer.writeln('DAFTAR KURSUS RESMI YANG TERSEDIA DI APLIKASI RIMO:');
    for (final c in courses) {
      buffer.writeln(
        '- ID: "${c.id}" | Judul: "${c.title}" | Kategori: "${c.category}" | Bahasa/Tools: "${c.language}" | Tags: ${c.tags.join(', ')} | Deskripsi: ${c.description}',
      );
    }
    return buffer.toString();
  }

  /// System instructions and output JSON schema for Gemini
  String _getSystemPrompt(List<CourseModel> courses) {
    return '''
Kamu adalah AI Career & Skill Advisor ahli di aplikasi edukasi "Rimo".
Tugasmu adalah menganalisis informasi lowongan pekerjaan (dari link URL atau gambar screenshot lowongan kerja) yang diberikan oleh pengguna, lalu merekomendasikan kursus pembelajaran yang BENAR-BENAR COCOK dari katalog Rimo.

${_buildCourseCatalogPrompt(courses)}

ATURAN WAJIB DAN KETAT:
1. Pahami secara seksama posisi pekerjaan, industri, dan keterampilan yang dicari dalam lowongan tersebut (misal: UI/UX Designer, Frontend Developer, Mobile Flutter Developer, Data Analyst, Digital Marketing, dsb).
2. PILIH HANYA KURSUS YANG RELEVAN dengan posisi dan keterampilan tersebut dari daftar katalog di atas!
   - Contoh: Jika lowongannya adalah UI/UX Designer atau Product Designer, PILIH HANYA kursus bertema UI/UX dan Design (seperti "UI/UX Design Masterclass" [course_3] atau "Desain Sistem & Prototyping Figma" [course_6]). JANGAN PERNAH merekomendasikan Data Analysis atau Akuntansi untuk lowongan UI/UX!
   - Contoh: Jika lowongannya adalah Data Analyst, PILIH kursus data (seperti "Python for Data Analysis" [course_1]).
   - Contoh: Jika lowongannya Flutter / Mobile Engineer, PILIH kursus mobile (seperti "Integrasi API Flutter & REST" [course_2]).
3. Hitung persentase relevansi (relevance_percentage) untuk setiap kursus yang kamu rekomendasikan (nilai antara 70 sampai 99, contoh: 96, 92, 85). Kursus yang paling tepat memiliki persentase tertinggi.
4. Tulis rangkuman analisis (summary) dalam bahasa Indonesia yang profesional dan jelas. Jelaskan mengapa posisi tersebut membutuhkan keterampilan tersebut dan alasan memilih kursus yang direkomendasikan.
5. Respon HARUS valid JSON persis dengan format berikut tanpa teks pengantar:
{
  "job_title": "Nama Posisi / Pekerjaan",
  "company_name": "Nama Perusahaan (atau Umum jika tidak ada)",
  "summary": "Ringkasan hasil analisis AI mengenai keterampilan yang dibutuhkan...",
  "required_skills": ["Keterampilan 1", "Keterampilan 2", "Keterampilan 3"],
  "recommended_courses": [
    {
      "course_id": "course_id_yang_cocok",
      "relevance_percentage": 95,
      "match_reason": "Alasan singkat mengapa kursus ini sangat sesuai"
    }
  ]
}
''';
  }

  /// Analyze a job posting link
  Future<SkillMatchResult> analyzeLink({
    required String url,
    List<CourseModel>? availableCourses,
  }) async {
    final courses = availableCourses ?? CourseModel.dummyCourses;
    final systemPrompt = _getSystemPrompt(courses);

    final promptText = '''
$systemPrompt

INFORMASI LOWONGAN PEKERJAAN DARI PENGGUNA:
Link / Teks lowongan: "$url"

Silakan analisis posisi dan keterampilan yang dicari, lalu cocokkan dengan kursus Rimo yang relevan.
''';

    final responseText = await _generateWithFallback([
      TextPart(promptText),
    ]);
    return _parseJsonResponse(responseText, courses);
  }

  /// Analyze an uploaded job posting image
  Future<SkillMatchResult> analyzeImage({
    String? imagePath,
    Uint8List? imageBytes,
    List<CourseModel>? availableCourses,
  }) async {
    final courses = availableCourses ?? CourseModel.dummyCourses;
    final systemPrompt = _getSystemPrompt(courses);

    final Uint8List bytes;
    if (imageBytes != null) {
      bytes = imageBytes;
    } else if (imagePath != null && imagePath.isNotEmpty) {
      bytes = await XFile(imagePath).readAsBytes();
    } else {
      throw Exception('Data gambar tidak ditemukan');
    }

    String mimeType = 'image/jpeg';
    if (imagePath != null) {
      final lower = imagePath.toLowerCase();
      if (lower.endsWith('.png')) {
        mimeType = 'image/png';
      } else if (lower.endsWith('.webp')) {
        mimeType = 'image/webp';
      }
    }

    final promptText = '''
$systemPrompt

GAMBAR LOWONGAN PEKERJAAN:
Perhatikan dan baca seluruh teks, judul posisi, persyaratan keahlian, dan deskripsi pekerjaan yang ada di gambar ini secara teliti.
Lakukan analisis mendalam dan kembalikan JSON sesuai format yang ditentukan.
''';

    final responseText = await _generateWithFallback([
      TextPart(promptText),
      DataPart(mimeType, bytes),
    ]);

    return _parseJsonResponse(responseText, courses);
  }

  SkillMatchResult _parseJsonResponse(
    String rawJson,
    List<CourseModel> courses,
  ) {
    var cleaned = rawJson.trim();
    if (cleaned.startsWith('```json')) {
      cleaned = cleaned.substring(7);
    } else if (cleaned.startsWith('```')) {
      cleaned = cleaned.substring(3);
    }
    if (cleaned.endsWith('```')) {
      cleaned = cleaned.substring(0, cleaned.length - 3);
    }
    cleaned = cleaned.trim();

    final decoded = jsonDecode(cleaned) as Map<String, dynamic>;
    return SkillMatchResult.fromJson(decoded, courses);
  }
}
