import 'package:flutter/material.dart';
import '../../core/theme/app_text_styles.dart';
import '../molecules/onboarding_header.dart';

class OnboardingTemplate extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String subtitle;
  final Widget content;
  final Widget bottomAction;
  final VoidCallback? onBack;

  const OnboardingTemplate({
    super.key,
    required this.currentStep,
    this.totalSteps = 2,
    required this.title,
    required this.subtitle,
    required this.content,
    required this.bottomAction,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: OnboardingHeader(
          currentStep: currentStep,
          totalSteps: totalSteps,
          onBack: onBack,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    // Header Title
                    Text(
                      title,
                      style: AppTextStyles.screenTitle,
                    ),

                    const SizedBox(height: 10),

                    // Subtitle
                    Text(
                      subtitle,
                      style: AppTextStyles.subtitle,
                    ),

                    const SizedBox(height: 24),

                    // Main Content (e.g. Grid or List)
                    content,

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Bottom Action Slot
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: bottomAction,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
