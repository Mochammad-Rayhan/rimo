import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

/// A section header with a leading icon and bold label text.
/// Used in the AI Skill Match page for "Paste link lowongan pekerjaan"
/// and "Unggah informasi lowongan pekerjaan" headers.
class AiSectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;

  const AiSectionHeader({
    super.key,
    required this.icon,
    required this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: iconColor ?? AppColors.primary,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }
}
