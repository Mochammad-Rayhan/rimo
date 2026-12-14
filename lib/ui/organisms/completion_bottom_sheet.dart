import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../models/user_model.dart';
import '../atoms/app_button.dart';

class CompletionBottomSheet extends StatelessWidget {
  final UserModel? user;
  final String? fallbackGoal;
  final VoidCallback onFinish;

  const CompletionBottomSheet({
    super.key,
    required this.user,
    this.fallbackGoal,
    required this.onFinish,
  });

  static Future<void> show(
    BuildContext context, {
    required UserModel? user,
    String? fallbackGoal,
    required VoidCallback onFinish,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CompletionBottomSheet(
        user: user,
        fallbackGoal: fallbackGoal,
        onFinish: onFinish,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 48,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.borderLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                  size: 42,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'Personalisasi Selesai! 🎉',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Akun dan preferensi belajar kamu telah tersimpan dengan aman di local storage perangkat.',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  color: AppColors.textMuted,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                children: [
                  _buildDataRow('Nama Lengkap', user?.name ?? '-'),
                  const Divider(height: 16, color: AppColors.borderLight),
                  _buildDataRow('Email', user?.email ?? '-'),
                  const Divider(height: 16, color: AppColors.borderLight),
                  _buildDataRow('Nomor HP', user?.phone ?? '-'),
                  const Divider(height: 16, color: AppColors.borderLight),
                  _buildDataRow(
                    'Minat Bidang',
                    user?.selectedInterests.join(', ') ?? '-',
                  ),
                  const Divider(height: 16, color: AppColors.borderLight),
                  _buildDataRow(
                    'Tujuan Belajar',
                    user?.selectedGoal ?? fallbackGoal ?? '-',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            AppButton(
              text: 'Selesai & Masuk Beranda',
              onPressed: onFinish,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }
}
