import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

// --- Interest Icons ---

class ProgrammingIcon extends StatelessWidget {
  const ProgrammingIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Container(
          width: 32,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(5),
          ),
          alignment: Alignment.center,
          child: Text(
            '</>',
            style: GoogleFonts.firaCode(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class DesignIcon extends StatelessWidget {
  const DesignIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Container(
          width: 30,
          height: 30,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: 7,
                left: 8,
                child: _colorDot(Colors.white),
              ),
              Positioned(
                top: 7,
                right: 8,
                child: _colorDot(const Color(0xFF93C5FD)),
              ),
              Positioned(
                bottom: 8,
                left: 11,
                child: _colorDot(Colors.white),
              ),
              Positioned(
                bottom: 6,
                right: 7,
                child: Transform.rotate(
                  angle: -0.6,
                  child: Container(
                    width: 3,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _colorDot(Color color) {
    return Container(
      width: 4.5,
      height: 4.5,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class BusinessIcon extends StatelessWidget {
  const BusinessIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.business_center_rounded,
          color: AppColors.primary,
          size: 26,
        ),
      ),
    );
  }
}

class LanguageIcon extends StatelessWidget {
  const LanguageIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.translate_rounded,
          color: AppColors.primary,
          size: 25,
        ),
      ),
    );
  }
}

class AIIcon extends StatelessWidget {
  const AIIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.smart_toy_rounded,
          color: AppColors.primary,
          size: 26,
        ),
      ),
    );
  }
}

class PublicSpeakingIcon extends StatelessWidget {
  const PublicSpeakingIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.mic_external_on_rounded,
          color: AppColors.primary,
          size: 26,
        ),
      ),
    );
  }
}

// --- Goal Icons ---

class JobGoalIcon extends StatelessWidget {
  const JobGoalIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(
            Icons.work_rounded,
            color: AppColors.primary,
            size: 24,
          ),
          Positioned(
            right: 8,
            bottom: 8,
            child: Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CareerShiftIcon extends StatelessWidget {
  const CareerShiftIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.sync_alt_rounded,
          color: AppColors.primary,
          size: 26,
        ),
      ),
    );
  }
}

class CareerGrowthIcon extends StatelessWidget {
  const CareerGrowthIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.bar_chart_rounded,
          color: AppColors.primary,
          size: 28,
        ),
      ),
    );
  }
}

class HobbyIcon extends StatelessWidget {
  const HobbyIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.lightbulb_rounded,
          color: AppColors.primary,
          size: 25,
        ),
      ),
    );
  }
}

class CertificateIcon extends StatelessWidget {
  const CertificateIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Icon(
          Icons.verified_outlined,
          color: AppColors.primary,
          size: 25,
        ),
      ),
    );
  }
}
