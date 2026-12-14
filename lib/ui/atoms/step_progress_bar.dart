import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class StepProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final double height;

  const StepProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 2,
    this.height = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        final bool isFilled = index < currentStep;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 3,
              right: index == totalSteps - 1 ? 0 : 3,
            ),
            child: Container(
              height: height,
              decoration: BoxDecoration(
                color: isFilled ? AppColors.primary : AppColors.borderLight,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        );
      }),
    );
  }
}
