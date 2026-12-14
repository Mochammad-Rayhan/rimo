import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../atoms/app_button.dart';
import '../molecules/labeled_text_field.dart';
import '../molecules/password_input_field.dart';
import '../molecules/register_prompt_footer.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isFormValid;
  final bool isLoading;
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;
  final VoidCallback onRegisterNavigation;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isFormValid,
    this.isLoading = false,
    required this.onSubmit,
    required this.onForgotPassword,
    required this.onRegisterNavigation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header Title
        Center(
          child: Text(
            'Masuk',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Text(
            'Masuk ke akun Anda untuk melanjutkan',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textMuted,
            ),
          ),
        ),

        const SizedBox(height: 28),

        // Email Field
        LabeledTextField(
          label: 'Email',
          controller: emailController,
          hintText: 'Masukkan email',
          keyboardType: TextInputType.emailAddress,
        ),

        const SizedBox(height: 16),

        // Kata Sandi Field
        PasswordInputField(
          label: 'Kata Sandi',
          controller: passwordController,
          hintText: 'Masukkan kata sandi',
        ),

        const SizedBox(height: 8),

        // Lupa Kata Sandi
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: onForgotPassword,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'Lupa Kata Sandi?',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Tombol "Masuk Sekarang"
        AppButton(
          buttonKey: const ValueKey('btn_login_submit'),
          text: 'Masuk Sekarang',
          isLoading: isLoading,
          onPressed: isFormValid && !isLoading ? onSubmit : null,
        ),

        const SizedBox(height: 32),

        // Footer "Belum memiliki akun? Daftar"
        RegisterPromptFooter(
          onRegisterTap: onRegisterNavigation,
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
