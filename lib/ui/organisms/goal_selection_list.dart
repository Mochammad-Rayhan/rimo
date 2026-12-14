import 'package:flutter/material.dart';
import '../atoms/category_icons.dart';
import '../molecules/goal_card.dart';

class GoalSelectionList extends StatelessWidget {
  final String? selectedGoalId;
  final ValueChanged<String> onSelectGoal;
  final List<GoalItem>? customGoals;

  const GoalSelectionList({
    super.key,
    required this.selectedGoalId,
    required this.onSelectGoal,
    this.customGoals,
  });

  static List<GoalItem> get defaultGoals => const [
        GoalItem(
          id: 'Mendapatkan Pekerjaan Baru',
          title: 'Mendapatkan Pekerjaan Baru',
          description: 'Persiapan karir dan peningkatan kompetensi diri',
          icon: JobGoalIcon(),
        ),
        GoalItem(
          id: 'Berpindah Karir',
          title: 'Berpindah Karir',
          description: 'Pelajari skill baru untuk memulai perjalanan karier yang berbeda.',
          icon: CareerShiftIcon(),
        ),
        GoalItem(
          id: 'Mengembangkan Karir',
          title: 'Mengembangkan Karir',
          description: 'Meningkatkan peluang promosi dan jenjang karir',
          icon: CareerGrowthIcon(),
        ),
        GoalItem(
          id: 'Hobi & Wawasan',
          title: 'Hobi & Wawasan',
          description: 'Belajar hal baru untuk pengembangan diri tanpa tekanan',
          icon: HobbyIcon(),
        ),
        GoalItem(
          id: 'Mendapatkan Sertifikat',
          title: 'Mendapatkan Sertifikat',
          description: 'Menambah bukti kompetensi melalui sertifikat',
          icon: CertificateIcon(),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final items = customGoals ?? defaultGoals;

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = selectedGoalId == item.id;
        return GoalCard(
          item: item,
          isSelected: isSelected,
          onTap: () => onSelectGoal(item.id),
        );
      },
    );
  }
}
