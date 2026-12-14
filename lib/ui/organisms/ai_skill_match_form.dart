import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../atoms/ai_section_header.dart';
import '../atoms/ai_upload_area.dart';
import '../atoms/app_divider.dart';

/// The main input form for the AI Skill Match feature.
/// Contains: paste link input, OR divider, image upload area,
/// and "Analisis Sekarang" button.
class AiSkillMatchForm extends StatelessWidget {
  final TextEditingController linkController;
  final String? selectedFileName;
  final String? selectedFilePath;
  final Uint8List? selectedImageBytes;
  final bool isAnalyzeEnabled;
  final bool isLoading;
  final VoidCallback? onUploadTap;
  final VoidCallback? onClearImage;
  final VoidCallback? onAnalyzeTap;

  const AiSkillMatchForm({
    super.key,
    required this.linkController,
    this.selectedFileName,
    this.selectedFilePath,
    this.selectedImageBytes,
    required this.isAnalyzeEnabled,
    this.isLoading = false,
    this.onUploadTap,
    this.onClearImage,
    this.onAnalyzeTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasLink = linkController.text.trim().isNotEmpty;
    final bool hasImage = selectedFilePath != null && selectedFilePath!.isNotEmpty;

    final bool isLinkEnabled = !hasImage;
    final bool isUploadEnabled = !hasLink;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // — Section 1: Paste Link
        AiSectionHeader(
          icon: Icons.link_rounded,
          label: 'Paste link lowongan pekerjaan',
        ),
        const SizedBox(height: 10),
        Opacity(
          opacity: isLinkEnabled ? 1.0 : 0.5,
          child: Container(
            decoration: BoxDecoration(
              color: isLinkEnabled
                  ? const Color(0xFFF1F5FD)
                  : const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isLinkEnabled
                    ? const Color(0xFFD6E4F7)
                    : const Color(0xFFE5E7EB),
                width: 1,
              ),
            ),
            child: TextField(
              controller: linkController,
              enabled: isLinkEnabled,
              style: AppTextStyles.inputText,
              decoration: InputDecoration(
                hintText: isLinkEnabled
                    ? 'Paste link disini!'
                    : 'Hapus gambar dahulu untuk paste link',
                hintStyle: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                  color: isLinkEnabled
                      ? const Color(0xFFA0B4CC)
                      : const Color(0xFF9CA3AF),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                suffixIcon: hasLink
                    ? IconButton(
                        icon: const Icon(
                          Icons.cancel_rounded,
                          size: 18,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          linkController.clear();
                        },
                      )
                    : null,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // — Divider ATAU
        const OrDivider(),

        const SizedBox(height: 20),

        // — Section 2: Upload Image
        AiSectionHeader(
          icon: Icons.image_outlined,
          label: 'Unggah informasi lowongan pekerjaan',
        ),
        const SizedBox(height: 10),
        AiUploadArea(
          onTap: isUploadEnabled ? onUploadTap : null,
          onClear: onClearImage,
          selectedFileName: selectedFileName,
          selectedFilePath: selectedFilePath,
          selectedImageBytes: selectedImageBytes,
          isEnabled: isUploadEnabled,
        ),

        const SizedBox(height: 24),

        // — Analisis Button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            child: ElevatedButton(
              onPressed: (isAnalyzeEnabled && !isLoading) ? onAnalyzeTap : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: const Color(0xFFD1D5DB),
                foregroundColor: Colors.white,
                disabledForegroundColor: const Color(0xFF9CA3AF),
                elevation: (isAnalyzeEnabled && !isLoading) ? 4 : 0,
                shadowColor: AppColors.primary.withValues(alpha: 0.35),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Menganalisis dengan AI...',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    )
                  : Text(
                      'Analisis Sekarang',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
