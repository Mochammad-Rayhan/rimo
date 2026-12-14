import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../models/search_history_model.dart';
import '../molecules/search_history_card.dart';

/// The "Riwayat Pencarian" (Search History) section of the AI Skill Match page.
/// Displays a list of previously searched job postings.
class SearchHistorySection extends StatelessWidget {
  final List<SearchHistoryModel> historyItems;
  final ValueChanged<SearchHistoryModel>? onItemTap;

  const SearchHistorySection({
    super.key,
    required this.historyItems,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    if (historyItems.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Riwayat Pencarian',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        ...historyItems.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SearchHistoryCard(
              history: item,
              onTap: () => onItemTap?.call(item),
            ),
          ),
        ),
      ],
    );
  }
}
