import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle screenTitle = GoogleFonts.plusJakartaSans(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: AppColors.textDark,
    height: 1.25,
  );

  static TextStyle authTitle = GoogleFonts.plusJakartaSans(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle subtitle = GoogleFonts.plusJakartaSans(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
    height: 1.4,
  );

  static TextStyle fieldLabel = GoogleFonts.plusJakartaSans(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textLabel,
  );

  static TextStyle inputText = GoogleFonts.plusJakartaSans(
    fontSize: 14,
    color: AppColors.textBody,
    fontWeight: FontWeight.w500,
  );

  static TextStyle inputHint = GoogleFonts.plusJakartaSans(
    fontSize: 14,
    color: AppColors.textSubtle,
    fontWeight: FontWeight.w400,
  );

  static TextStyle buttonText = GoogleFonts.plusJakartaSans(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static TextStyle cardTitle = GoogleFonts.plusJakartaSans(
    fontSize: 14.5,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  static TextStyle cardDescription = GoogleFonts.plusJakartaSans(
    fontSize: 10.5,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
    height: 1.3,
  );
}
