import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../models/search_history_model.dart';
import '../../models/skill_match_result.dart';
import '../../services/gemini_service.dart';
import '../../services/local_storage_service.dart';
import '../organisms/ai_skill_match_form.dart';
import '../organisms/search_history_section.dart';
import 'ai_result_page.dart';

/// The AI Skill Match page — the center navbar feature.
///
/// Users can:
/// 1. Paste a job posting URL
/// 2. Upload a job posting image/screenshot from device gallery or camera
/// 3. Tap "Analisis Sekarang" to let Gemini AI analyze the job posting
///    and recommend matching learning courses with AI-calculated relevance.
/// 4. View search history ("Riwayat Pencarian").
class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _AiPageState();
}

class _AiPageState extends State<AiPage> {
  final TextEditingController _linkController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  final GeminiService _geminiService = GeminiService();

  String? _selectedFileName;
  String? _selectedFilePath;
  Uint8List? _selectedImageBytes;
  bool _isLoading = false;
  List<SearchHistoryModel> _searchHistory = [];

  @override
  void initState() {
    super.initState();
    _searchHistory = SearchHistoryModel.dummyHistory;
    _linkController.addListener(_onInputChanged);
  }

  @override
  void dispose() {
    _linkController.removeListener(_onInputChanged);
    _linkController.dispose();
    super.dispose();
  }

  void _onInputChanged() {
    // Trigger rebuild to update analyze button state
    setState(() {});
  }

  bool get _isAnalyzeEnabled =>
      _linkController.text.trim().isNotEmpty ||
      (_selectedFilePath != null && _selectedFilePath!.isNotEmpty);

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();
        setState(() {
          _selectedFilePath = pickedFile.path;
          _selectedFileName = pickedFile.name;
          _selectedImageBytes = bytes;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Gambar "${pickedFile.name}" berhasil diunggah',
                style: GoogleFonts.plusJakartaSans(),
              ),
              backgroundColor: AppColors.primary,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Gagal memilih gambar: $e',
              style: GoogleFonts.plusJakartaSans(),
            ),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _clearSelectedImage() {
    setState(() {
      _selectedFilePath = null;
      _selectedFileName = null;
      _selectedImageBytes = null;
    });
  }

  void _handleUploadTap() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Unggah Informasi Lowongan',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Pilih sumber gambar lowongan kerja dari perangkat Anda',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 18),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.photo_library_outlined,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(
                    'Pilih dari Galeri',
                    style: GoogleFonts.plusJakartaSans(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(
                    'Ambil Foto dengan Kamera',
                    style: GoogleFonts.plusJakartaSans(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleAnalyzeTap() async {
    if (_isLoading) return;

    final inputLink = _linkController.text.trim();
    final inputFilePath = _selectedFilePath;

    if (inputLink.isEmpty && (inputFilePath == null || inputFilePath.isEmpty)) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final SkillMatchResult result;
      if (inputLink.isNotEmpty) {
        result = await _geminiService.analyzeLink(url: inputLink);
      } else {
        result = await _geminiService.analyzeImage(
          imagePath: inputFilePath,
          imageBytes: _selectedImageBytes,
        );
      }

      // Persist last skill match result for Home card
      await LocalStorageService.saveLastSkillMatch(result);

      // Add to search history at the top
      final newHistoryItem = SearchHistoryModel(
        companyName: result.companyName,
        jobTitle: result.jobTitle,
        searchDate: DateTime.now(),
      );

      setState(() {
        _searchHistory = [newHistoryItem, ..._searchHistory];
        _isLoading = false;
      });

      if (!mounted) return;

      // Navigate to the AI Result Page
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AiResultPage(result: result),
        ),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Terjadi kendala saat menganalisis: $e',
              style: GoogleFonts.plusJakartaSans(),
            ),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _handleHistoryTap(SearchHistoryModel item) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final result = await _geminiService.analyzeLink(
        url: '${item.companyName} ${item.jobTitle}',
      );

      setState(() {
        _isLoading = false;
      });

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AiResultPage(result: result),
        ),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 24),

                // — Page Title
                Text(
                  'AI Skill Match',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),

                // — Subtitle
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    'Temukan keterampilan yang dibutuhkan\nindustri secara otomatis dengan bantuan AI',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textMuted,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // — AI Skill Match Form
                AiSkillMatchForm(
                  linkController: _linkController,
                  selectedFileName: _selectedFileName,
                  selectedFilePath: _selectedFilePath,
                  selectedImageBytes: _selectedImageBytes,
                  isAnalyzeEnabled: _isAnalyzeEnabled,
                  isLoading: _isLoading,
                  onUploadTap: _handleUploadTap,
                  onClearImage: _clearSelectedImage,
                  onAnalyzeTap: _handleAnalyzeTap,
                ),

                const SizedBox(height: 28),

                // — Search History
                SearchHistorySection(
                  historyItems: _searchHistory,
                  onItemTap: _handleHistoryTap,
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
