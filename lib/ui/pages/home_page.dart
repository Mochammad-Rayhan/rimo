import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../models/course_model.dart';
import '../../models/skill_match_result.dart';
import '../../models/user_model.dart';
import '../../services/local_storage_service.dart';
import '../molecules/home_header.dart';
import '../organisms/course_recommendation_section.dart';
import '../organisms/home_bottom_navigation_bar.dart';
import '../organisms/home_skill_match_card.dart';
import '../organisms/learning_categories_section.dart';
import '../templates/home_template.dart';
import 'ai_page.dart';
import 'ai_result_page.dart';
import 'course_detail_page.dart';
import 'my_class_page.dart';
import 'profile_page.dart';
import 'project_page.dart';

class HomePage extends StatefulWidget {
  final UserModel? user;

  const HomePage({super.key, this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  UserModel? _currentUser;
  String? _selectedCategory = 'Coding';
  int _currentNavIndex = 0;
  List<CourseModel> _allCourses = [];
  SkillMatchResult? _lastSkillMatch;

  @override
  void initState() {
    super.initState();
    _currentUser = widget.user;
    _allCourses = CourseModel.dummyCourses;
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final storedUser = _currentUser ?? await LocalStorageService.getUser();
    final lastSkillMatch = await LocalStorageService.getLastSkillMatch();
    if (mounted) {
      setState(() {
        _currentUser = storedUser;
        _lastSkillMatch = lastSkillMatch;
      });
    }
  }

  Future<void> _handleRefresh() async {
    final refreshedUser = await LocalStorageService.getUser();
    final lastSkillMatch = await LocalStorageService.getLastSkillMatch();
    if (mounted) {
      setState(() {
        _currentUser = refreshedUser ?? _currentUser;
        _lastSkillMatch = lastSkillMatch;
      });
    }
  }

  void _onCategorySelected(String categoryId) {
    setState(() {
      if (_selectedCategory == categoryId) {
        _selectedCategory = null; // Toggle off if tapped again
      } else {
        _selectedCategory = categoryId;
      }
    });
  }

  List<CourseModel> get _filteredCourses {
    if (_selectedCategory == null || _selectedCategory == 'Lainnya') {
      return _allCourses;
    }
    final filtered = _allCourses
        .where((c) => c.category.toLowerCase() == _selectedCategory!.toLowerCase())
        .toList();
    return filtered.isNotEmpty ? filtered : _allCourses;
  }

  void _handleViewLastSkillMatch() {
    if (_lastSkillMatch == null) {
      _handleCenterActionTap();
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AiResultPage(result: _lastSkillMatch!),
      ),
    );
  }

  void _handleCourseTap(CourseModel course) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CourseDetailPage(course: course),
      ),
    );
  }

  void _handleNotificationTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Tidak ada notifikasi baru saat ini.',
          style: GoogleFonts.plusJakartaSans(),
        ),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleCenterActionTap() {
    setState(() {
      _currentNavIndex = 4; // AI page
    });
  }

  void _handleTabSelected(int index) {
    setState(() {
      _currentNavIndex = index;
    });
    if (index == 0) {
      _loadInitialData();
    }
  }

  /// Build the home content (index 0)
  Widget _buildHomeContent() {
    final displayName = (_currentUser != null && _currentUser!.name.trim().isNotEmpty)
        ? _currentUser!.name
        : 'Zayyan Raka';

    return HomeTemplate(
      onRefresh: _handleRefresh,
      header: HomeHeader(
        userName: displayName,
        onNotificationTap: _handleNotificationTap,
      ),
      heroSection: HomeSkillMatchCard(
        userGoal: _currentUser?.selectedGoal,
        lastResult: _lastSkillMatch,
        onAnalyzeTap: _handleCenterActionTap,
        onViewResultTap: _handleViewLastSkillMatch,
      ),
      categoriesSection: LearningCategoriesSection(
        selectedCategory: _selectedCategory,
        onCategorySelected: _onCategorySelected,
      ),
      recommendationSection: CourseRecommendationSection(
        courses: _filteredCourses,
        onCourseTap: _handleCourseTap,
        onSeeAllTap: () => setState(() => _selectedCategory = null),
      ),
      bottomNavigationBar: HomeBottomNavigationBar(
        currentIndex: _currentNavIndex,
        onTabSelected: _handleTabSelected,
        onCenterActionTap: _handleCenterActionTap,
      ),
    );
  }

  /// Wrap a child page with the shared bottom navigation bar
  Widget _wrapWithNavBar(Widget child) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: child,
      bottomNavigationBar: HomeBottomNavigationBar(
        currentIndex: _currentNavIndex,
        onTabSelected: _handleTabSelected,
        onCenterActionTap: _handleCenterActionTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentNavIndex) {
      case 1:
        return _wrapWithNavBar(MyClassPage(
          onExploreTap: () => _handleTabSelected(0),
        ));
      case 2:
        return _wrapWithNavBar(const ProjectPage());
      case 3:
        return _wrapWithNavBar(
          ProfilePage(
            user: _currentUser,
            onUserUpdated: (updated) {
              setState(() => _currentUser = updated);
            },
          ),
        );
      case 4:
        return _wrapWithNavBar(const AiPage());
      case 0:
      default:
        return _buildHomeContent();
    }
  }
}
