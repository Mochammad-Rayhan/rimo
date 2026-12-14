import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../atoms/step_progress_bar.dart';

class OnboardingHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final VoidCallback? onBack;

  const OnboardingHeader({
    super.key,
    required this.currentStep,
    this.totalSteps = 2,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          children: [
            IconButton(
              onPressed: onBack ??
                  () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
              icon: const Icon(
                Icons.chevron_left_rounded,
                color: AppColors.textDark,
                size: 32,
              ),
              splashRadius: 24,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: StepProgressBar(
                currentStep: currentStep,
                totalSteps: totalSteps,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              '$currentStep/$totalSteps',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
