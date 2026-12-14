import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../atoms/app_button.dart';
import '../molecules/labeled_text_field.dart';
import '../molecules/login_prompt_footer.dart';
import '../molecules/password_input_field.dart';
import '../molecules/phone_input_field.dart';
import '../molecules/terms_and_privacy_notice.dart';

class RegisterForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final bool isFormValid;
  final VoidCallback onSubmit;
  final VoidCallback onLoginNavigation;

  const RegisterForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.isFormValid,
    required this.onSubmit,
    required this.onLoginNavigation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header Title
        Center(
          child: Text(
            'Daftar',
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
            'Buat akun untuk memulai',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textMuted,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Nama Lengkap Field
        LabeledTextField(
          label: 'Nama Lengkap',
          controller: nameController,
          hintText: 'Masukkan Nama Lengkap',
          keyboardType: TextInputType.name,
        ),

        const SizedBox(height: 16),

        // Email Field
        LabeledTextField(
          label: 'Email',
          controller: emailController,
          hintText: 'Masukkan email',
          keyboardType: TextInputType.emailAddress,
        ),

        const SizedBox(height: 16),

        // Nomor Handphone Field
        PhoneInputField(
          controller: phoneController,
        ),

        const SizedBox(height: 16),

        // Atur Kata Sandi Field
        PasswordInputField(
          controller: passwordController,
        ),

        const SizedBox(height: 24),

        // Tombol "Daftar Sekarang"
        AppButton(
          text: 'Daftar Sekarang',
          onPressed: isFormValid ? onSubmit : null,
        ),

        const SizedBox(height: 16),

        // Syarat & Ketentuan note
        const TermsAndPrivacyNotice(),

        const SizedBox(height: 28),

        // Footer "Sudah memiliki akun? Masuk"
        LoginPromptFooter(
          onLoginTap: onLoginNavigation,
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
