import 'package:flutter/material.dart';
import '../../models/user_model.dart';
import '../../services/local_storage_service.dart';
import '../atoms/app_button.dart';
import '../organisms/completion_bottom_sheet.dart';
import '../organisms/goal_selection_list.dart';
import '../templates/onboarding_template.dart';
import 'home_page.dart';

class GoalSelectionPage extends StatefulWidget {
  final UserModel? user;

  const GoalSelectionPage({super.key, this.user});

  @override
  State<GoalSelectionPage> createState() => _GoalSelectionPageState();
}

class _GoalSelectionPageState extends State<GoalSelectionPage> {
  // Default selected as shown in Figma mockup
  String? _selectedGoalId = 'Mengembangkan Karir';
  bool _isLoading = false;

  void _selectGoal(String id) {
    setState(() {
      _selectedGoalId = id;
    });
  }

  Future<void> _handleFinish() async {
    if (_selectedGoalId == null) return;

    setState(() {
      _isLoading = true;
    });

    // Save selected goal in local storage
    await LocalStorageService.updateUserGoal(_selectedGoalId!);

    // Retrieve updated profile from local storage
    final updatedUser = await LocalStorageService.getUser();

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    // Show completion bottom sheet displaying all saved local user profile data
    CompletionBottomSheet.show(
      context,
      user: updatedUser,
      fallbackGoal: _selectedGoalId,
      onFinish: () {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => HomePage(user: updatedUser),
          ),
          (route) => false,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingTemplate(
      currentStep: 2,
      totalSteps: 2,
      title: 'Apa tujuan anda\nbelajar di RIMO?',
      subtitle:
          'Kami akan menyesuaikan materi dan pelatihan berdasarkan tujuan yang kamu pilih',
      content: GoalSelectionList(
        selectedGoalId: _selectedGoalId,
        onSelectGoal: _selectGoal,
      ),
      bottomAction: AppButton(
        buttonKey: const ValueKey('btn_goal_selanjutnya'),
        text: 'Selanjutnya',
        height: 52,
        borderRadius: 26,
        isLoading: _isLoading,
        onPressed: _selectedGoalId != null && !_isLoading ? _handleFinish : null,
      ),
    );
  }
}
