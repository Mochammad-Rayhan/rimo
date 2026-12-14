import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class PromoIndicatorDot extends StatelessWidget {
  final bool isActive;

  const PromoIndicatorDot({
    super.key,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: isActive ? 22 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.disabledBg,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
