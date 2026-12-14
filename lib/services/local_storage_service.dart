import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/course_model.dart';
import '../models/skill_match_result.dart';
import '../models/user_model.dart';

class LocalStorageService {
  static const String _userKey = 'rimo_registered_user';
  static const String _enrolledCoursesKey = 'rimo_enrolled_courses';
  static const String _lastSkillMatchKey = 'rimo_last_skill_match';
  static UserModel? _memoryFallbackUser;
  static final Set<String> _memoryEnrolledCourses = {};
  static SkillMatchResult? _memoryLastSkillMatch;

  /// Menyimpan data user yang telah mendaftar ke Local Storage
  static Future<bool> saveUser(UserModel user) async {
    _memoryFallbackUser = user;
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(_userKey, user.toJson());
    } catch (e) {
      // In case native plugin is still binding, fallback to memory cache
      return true;
    }
  }

  /// Mengambil data user yang tersimpan
  static Future<UserModel?> getUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_userKey);
      if (userJson != null && userJson.isNotEmpty) {
        return UserModel.fromJson(userJson);
      }
    } catch (e) {
      // Return memory fallback if native plugin is unavailable
    }
    return _memoryFallbackUser;
  }

  /// Memperbarui daftar minat bidang yang dipilih oleh user
  static Future<bool> updateUserInterests(List<String> interests) async {
    final currentUser = await getUser();
    if (currentUser != null) {
      final updatedUser = currentUser.copyWith(selectedInterests: interests);
      return await saveUser(updatedUser);
    }
    return false;
  }

  /// Memperbarui tujuan belajar yang dipilih oleh user
  static Future<bool> updateUserGoal(String goal) async {
    final currentUser = await getUser();
    if (currentUser != null) {
      final updatedUser = currentUser.copyWith(selectedGoal: goal);
      return await saveUser(updatedUser);
    }
    return false;
  }

  /// Menghapus data user tersimpan (untuk logout atau reset)
  static Future<bool> clearUser() async {
    _memoryFallbackUser = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_userKey);
    } catch (e) {
      return true;
    }
  }

  /// Mendaftarkan / membeli kursus dan menyimpannya ke local storage
  static Future<bool> enrollCourse(String courseId) async {
    _memoryEnrolledCourses.add(courseId);
    try {
      final prefs = await SharedPreferences.getInstance();
      final currentList = prefs.getStringList(_enrolledCoursesKey) ?? [];
      if (!currentList.contains(courseId)) {
        currentList.add(courseId);
        return await prefs.setStringList(_enrolledCoursesKey, currentList);
      }
      return true;
    } catch (e) {
      return true;
    }
  }

  /// Mengambil daftar ID kursus yang sudah dibeli / didaftarkan
  static Future<List<String>> getEnrolledCourseIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList(_enrolledCoursesKey);
      if (list != null) {
        _memoryEnrolledCourses.addAll(list);
        return list;
      }
    } catch (e) {
      // Fallback to memory
    }
    return _memoryEnrolledCourses.toList();
  }

  /// Mengecek apakah kursus dengan ID tertentu sudah dibeli
  static Future<bool> isCourseEnrolled(String courseId) async {
    if (_memoryEnrolledCourses.contains(courseId)) return true;
    final ids = await getEnrolledCourseIds();
    return ids.contains(courseId);
  }

  /// Menyimpan hasil analisis AI Skill Match terakhir ke local storage
  static Future<bool> saveLastSkillMatch(SkillMatchResult result) async {
    _memoryLastSkillMatch = result;
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(
        _lastSkillMatchKey,
        json.encode(result.toJson()),
      );
    } catch (e) {
      return true;
    }
  }

  /// Mengambil hasil analisis AI Skill Match terakhir
  static Future<SkillMatchResult?> getLastSkillMatch() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final rawJson = prefs.getString(_lastSkillMatchKey);
      if (rawJson != null && rawJson.isNotEmpty) {
        final map = json.decode(rawJson) as Map<String, dynamic>;
        final result = SkillMatchResult.fromJson(map, CourseModel.dummyCourses);
        _memoryLastSkillMatch = result;
        return result;
      }
    } catch (e) {
      // Fallback to memory
    }
    return _memoryLastSkillMatch;
  }
}
