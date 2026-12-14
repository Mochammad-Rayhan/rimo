import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../models/user_model.dart';
import '../../services/local_storage_service.dart';
import '../organisms/login_form.dart';
import '../templates/auth_template.dart';
import 'home_page.dart';
import 'interest_selection_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isFormValid = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_checkFormValidity);
    _passwordController.addListener(_checkFormValidity);
  }

  void _checkFormValidity() {
    final isValid = _emailController.text.trim().isNotEmpty &&
        _passwordController.text.trim().length >= 8;

    if (isValid != _isFormValid) {
      setState(() {
        _isFormValid = isValid;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_isFormValid) return;

    setState(() {
      _isLoading = true;
    });

    final enteredEmail = _emailController.text.trim();
    final enteredPassword = _passwordController.text;

    // Check stored user data
    final storedUser = await LocalStorageService.getUser();

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    if (storedUser != null) {
      final isEmailMatch = storedUser.email.toLowerCase() == enteredEmail.toLowerCase();
      final isPasswordMatch = storedUser.password == enteredPassword;

      if (!isEmailMatch || !isPasswordMatch) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Email atau kata sandi tidak cocok!',
              style: GoogleFonts.plusJakartaSans(color: Colors.white),
            ),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        return;
      }

      // Success matching registered user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Login berhasil! Selamat datang kembali, ${storedUser.name}',
            style: GoogleFonts.plusJakartaSans(color: Colors.white),
          ),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );

      final targetPage = (storedUser.selectedGoal != null)
          ? HomePage(user: storedUser)
          : InterestSelectionPage(user: storedUser);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => targetPage),
      );
    } else {
      // If user logs in directly without prior registration, initialize user session
      final defaultName = enteredEmail.contains('@')
          ? enteredEmail.split('@').first
          : 'Pengguna RiMO';
      final newUser = UserModel(
        name: defaultName,
        email: enteredEmail,
        phone: '',
        password: enteredPassword,
      );

      await LocalStorageService.saveUser(newUser);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Login berhasil! Selamat datang di RiMO',
            style: GoogleFonts.plusJakartaSans(color: Colors.white),
          ),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => InterestSelectionPage(user: newUser),
        ),
      );
    }
  }

  void _handleForgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Instruksi pemulihan kata sandi telah dikirim ke email Anda.',
          style: GoogleFonts.plusJakartaSans(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _handleRegisterNavigation() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RegisterPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthTemplate(
      child: LoginForm(
        emailController: _emailController,
        passwordController: _passwordController,
        isFormValid: _isFormValid,
        isLoading: _isLoading,
        onSubmit: _handleLogin,
        onForgotPassword: _handleForgotPassword,
        onRegisterNavigation: _handleRegisterNavigation,
      ),
    );
  }
}
