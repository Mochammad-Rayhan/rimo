import 'package:flutter/material.dart';

class PromoBannerModel {
  final String id;
  final String badge;
  final String title;
  final String description;
  final String actionText;
  final List<Color> gradientColors;
  final IconData icon;

  const PromoBannerModel({
    required this.id,
    required this.badge,
    required this.title,
    required this.description,
    required this.actionText,
    required this.gradientColors,
    required this.icon,
  });

  static List<PromoBannerModel> get defaultBanners => [
        const PromoBannerModel(
          id: 'promo_1',
          badge: 'PROMO SPESIAL 🎉',
          title: 'Diskon 50% Kelas Baru!',
          description:
              'Kuasai skill teknologi dan data masa depan dengan potongan harga spesial hingga 50%.',
          actionText: 'Klaim Sekarang',
          gradientColors: [
            Color(0xFF1E3A8A), // Deep royal blue
            Color(0xFF2563EB), // RiMO Primary blue
            Color(0xFF3B82F6), // Bright blue
          ],
          icon: Icons.local_fire_department_rounded,
        ),
        const PromoBannerModel(
          id: 'promo_2',
          badge: 'ROADMAP 2026 🚀',
          title: 'Akselerasi Karir Digital',
          description:
              'Ikuti kurikulum terstruktur dari nol hingga siap kerja dengan pendampingan mentor.',
          actionText: 'Lihat Roadmap',
          gradientColors: [
            Color(0xFF0F766E), // Teal dark
            Color(0xFF0D9488), // Teal primary
            Color(0xFF14B8A6), // Cyan accent
          ],
          icon: Icons.trending_up_rounded,
        ),
        const PromoBannerModel(
          id: 'promo_3',
          badge: 'BEASISWA BELAJAR 🌟',
          title: 'Program Beasiswa RiMO',
          description:
              'Dapatkan akses penuh ke seluruh kelas premium dan bootcamp bersertifikasi industri.',
          actionText: 'Daftar Seleksi',
          gradientColors: [
            Color(0xFF4C1D95), // Deep purple
            Color(0xFF7C3AED), // Violet
            Color(0xFF8B5CF6), // Purple light
          ],
          icon: Icons.workspace_premium_rounded,
        ),
      ];
}
