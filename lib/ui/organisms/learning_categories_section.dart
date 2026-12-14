import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../atoms/category_item_card.dart';

class LearningCategoriesSection extends StatelessWidget {
  final String? selectedCategory;
  final ValueChanged<String>? onCategorySelected;

  const LearningCategoriesSection({
    super.key,
    this.selectedCategory,
    this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'id': 'Coding', 'label': 'Coding', 'icon': const _CodeBracketIcon()},
      {
        'id': 'Design',
        'label': 'Design',
        'icon': const Icon(Icons.palette_outlined, size: 28),
      },
      {
        'id': 'Marketing',
        'label': 'Marketing',
        'icon': const Icon(Icons.campaign_outlined, size: 28),
      },
      {
        'id': 'Lainnya',
        'label': 'Lainnya',
        'icon': const Icon(Icons.grid_view_rounded, size: 26),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Text(
          'Kategori Pembelajaran',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),

        const SizedBox(height: 14),

        // 4 Category Items evenly spaced
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories.map((cat) {
            final id = cat['id'] as String;
            final label = cat['label'] as String;
            final iconWidget = cat['icon'] as Widget;
            final isSelected = selectedCategory == id;

            return CategoryItemCard(
              iconWidget: iconWidget,
              label: label,
              isSelected: isSelected,
              onTap: () {
                onCategorySelected?.call(id);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _CodeBracketIcon extends StatelessWidget {
  const _CodeBracketIcon();

  @override
  Widget build(BuildContext context) {
    final iconColor = IconTheme.of(context).color ?? AppColors.primary;
    return Text(
      '< / >',
      style: GoogleFonts.firaCode(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.0,
        color: iconColor,
      ),
    );
  }
}
