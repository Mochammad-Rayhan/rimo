import 'package:flutter/material.dart';
import '../atoms/category_icons.dart';
import '../molecules/interest_card.dart';

class InterestSelectionGrid extends StatelessWidget {
  final Set<String> selectedInterests;
  final ValueChanged<String> onToggleInterest;
  final List<InterestItem>? customInterests;

  const InterestSelectionGrid({
    super.key,
    required this.selectedInterests,
    required this.onToggleInterest,
    this.customInterests,
  });

  static List<InterestItem> get defaultInterests => const [
        InterestItem(
          id: 'Programming',
          title: 'Programming',
          description: 'Pelajari logika dan bahasa pemrograman',
          icon: ProgrammingIcon(),
        ),
        InterestItem(
          id: 'Desain',
          title: 'Desain',
          description: 'Pelajari desain grafis, UI/UX, dan kreativitas visual',
          icon: DesignIcon(),
        ),
        InterestItem(
          id: 'Bisnis & Keuangan',
          title: 'Bisnis & Keuangan',
          description: 'Pahami manajamen bisnis, keuangan, dan strategi usaha',
          icon: BusinessIcon(),
        ),
        InterestItem(
          id: 'Bahasa',
          title: 'Bahasa',
          description: 'Tingkatkan kemampuan komunikasi berbagai bahasa',
          icon: LanguageIcon(),
        ),
        InterestItem(
          id: 'Artificial Intelligence',
          title: 'Artificial Intelligence',
          description: 'Pelajari pengembangan AI dan Machine learning',
          icon: AIIcon(),
        ),
        InterestItem(
          id: 'Public speaking',
          title: 'Public speaking',
          description: 'Tingkatkan kemampuan berbicara di depan umum',
          icon: PublicSpeakingIcon(),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final items = customInterests ?? defaultInterests;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.88,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = selectedInterests.contains(item.id);
        return InterestCard(
          item: item,
          isSelected: isSelected,
          onTap: () => onToggleInterest(item.id),
        );
      },
    );
  }
}
