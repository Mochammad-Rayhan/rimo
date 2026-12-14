import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

class RegisterPromptFooter extends StatelessWidget {
  final VoidCallback onRegisterTap;

  const RegisterPromptFooter({
    super.key,
    required this.onRegisterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Belum memiliki akun? ',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            color: AppColors.textDark,
          ),
        ),
        GestureDetector(
          key: const ValueKey('btn_go_to_register'),
          onTap: onRegisterTap,
          child: Text(
            'Daftar',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
