import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../models/user_model.dart';
import '../../services/local_storage_service.dart';
import '../atoms/app_button.dart';
import '../organisms/interest_selection_grid.dart';
import '../templates/onboarding_template.dart';
import 'goal_selection_page.dart';

class InterestSelectionPage extends StatefulWidget {
  final UserModel? user;

  const InterestSelectionPage({super.key, this.user});

  @override
  State<InterestSelectionPage> createState() => _InterestSelectionPageState();
}

class _InterestSelectionPageState extends State<InterestSelectionPage> {
  final Set<String> _selectedInterests = {'Programming'}; // Default selected as in Figma
  bool _isLoading = false;

  void _toggleInterest(String id) {
    setState(() {
      if (_selectedInterests.contains(id)) {
        _selectedInterests.remove(id);
      } else {
        if (_selectedInterests.length >= 3) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Maksimal memilih 3 bidang minat',
                style: GoogleFonts.plusJakartaSans(color: Colors.white),
              ),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );
          return;
        }
        _selectedInterests.add(id);
      }
    });
  }

  Future<void> _handleNext() async {
    if (_selectedInterests.isEmpty) return;

    setState(() {
      _isLoading = true;
    });

    // Update interests in local storage
    await LocalStorageService.updateUserInterests(_selectedInterests.toList());

    // Fetch the stored user to verify
    final storedUser = await LocalStorageService.getUser();

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    // Navigate to step 2/2: Goal Selection Page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GoalSelectionPage(user: storedUser),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingTemplate(
      currentStep: 1,
      totalSteps: 2,
      title: 'Bidang apa yang\ningin kamu minati?',
      subtitle:
          'Pilih minimal 1-3 minat bidang yang ingin anda pelajari untuk menyesuaikan rekomendasi kelas',
      content: InterestSelectionGrid(
        selectedInterests: _selectedInterests,
        onToggleInterest: _toggleInterest,
      ),
      bottomAction: AppButton(
        buttonKey: const ValueKey('btn_selanjutnya'),
        text: 'Selanjutnya',
        height: 52,
        borderRadius: 26,
        isLoading: _isLoading,
        onPressed: _selectedInterests.isNotEmpty && !_isLoading ? _handleNext : null,
      ),
    );
  }
}
