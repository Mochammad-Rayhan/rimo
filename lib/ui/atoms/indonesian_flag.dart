import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class IndonesianFlag extends StatelessWidget {
  final double width;
  final double height;

  const IndonesianFlag({
    super.key,
    this.width = 22,
    this.height = 15,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: AppColors.border, width: 0.8),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            child: Container(color: AppColors.flagRed),
          ),
          Expanded(
            child: Container(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
