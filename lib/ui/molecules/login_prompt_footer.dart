import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

class LoginPromptFooter extends StatelessWidget {
  final VoidCallback onLoginTap;

  const LoginPromptFooter({
    super.key,
    required this.onLoginTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Sudah memiliki akun? ',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            color: AppColors.textDark,
          ),
        ),
        GestureDetector(
          key: const ValueKey('btn_go_to_login'),
          onTap: onLoginTap,
          child: Text(
            'Masuk',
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
