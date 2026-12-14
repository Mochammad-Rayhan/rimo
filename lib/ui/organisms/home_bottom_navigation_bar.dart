import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../molecules/bottom_nav_button.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback? onCenterActionTap;

  const HomeBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    this.onCenterActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(color: Color(0xFFF1F5F9), width: 1.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. Home
                BottomNavButton(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  isActive: currentIndex == 0,
                  onTap: () => onTabSelected(0),
                ),

                // 2. MyClass
                BottomNavButton(
                  icon: Icons.menu_book_rounded,
                  label: 'MyClass',
                  isActive: currentIndex == 1,
                  onTap: () => onTabSelected(1),
                ),

                // 3. Center Sparkle Action Button
                GestureDetector(
                  onTap: onCenterActionTap,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3B82F6), AppColors.primary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.auto_awesome,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                  ),
                ),

                // 4. Project
                BottomNavButton(
                  icon: Icons.school_outlined,
                  label: 'Project',
                  isActive: currentIndex == 2,
                  onTap: () => onTabSelected(2),
                ),

                // 5. Profile
                BottomNavButton(
                  icon: Icons.person_outline_rounded,
                  label: 'Profile',
                  isActive: currentIndex == 3,
                  onTap: () => onTabSelected(3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
