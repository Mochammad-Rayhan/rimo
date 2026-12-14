import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../molecules/auth_header.dart';

class AuthTemplate extends StatelessWidget {
  final Widget child;
  final Widget? customHeader;
  final VoidCallback? onBack;

  const AuthTemplate({
    super.key,
    required this.child,
    this.customHeader,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top Navigation & Logo Header
            customHeader ?? AuthHeader(onBack: onBack),

            const SizedBox(height: 12),

            // Main White Content Container
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
                  child: child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
