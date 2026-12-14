import 'course_model.dart';

/// Represents a single course recommendation from the AI analysis.
class RecommendedCourseMatch {
  final String courseId;
  final int relevancePercentage;
  final String matchReason;
  final CourseModel? course;

  const RecommendedCourseMatch({
    required this.courseId,
    required this.relevancePercentage,
    required this.matchReason,
    this.course,
  });

  RecommendedCourseMatch copyWith({
    String? courseId,
    int? relevancePercentage,
    String? matchReason,
    CourseModel? course,
  }) {
    return RecommendedCourseMatch(
      courseId: courseId ?? this.courseId,
      relevancePercentage: relevancePercentage ?? this.relevancePercentage,
      matchReason: matchReason ?? this.matchReason,
      course: course ?? this.course,
    );
  }

  factory RecommendedCourseMatch.fromJson(Map<String, dynamic> json) {
    return RecommendedCourseMatch(
      courseId: json['course_id'] as String? ?? '',
      relevancePercentage: (json['relevance_percentage'] as num?)?.toInt() ?? 80,
      matchReason: json['match_reason'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'course_id': courseId,
    'relevance_percentage': relevancePercentage,
    'match_reason': matchReason,
  };
}

/// The result returned by Gemini AI Skill Match analysis.
class SkillMatchResult {
  final String jobTitle;
  final String companyName;
  final String summary;
  final List<String> requiredSkills;
  final List<RecommendedCourseMatch> recommendedCourses;

  const SkillMatchResult({
    required this.jobTitle,
    required this.companyName,
    required this.summary,
    required this.requiredSkills,
    required this.recommendedCourses,
  });

  factory SkillMatchResult.fromJson(
    Map<String, dynamic> json,
    List<CourseModel> allCourses,
  ) {
    final rawList = json['recommended_courses'] as List<dynamic>? ?? [];
    final recommendations = rawList.map((item) {
      final rec = RecommendedCourseMatch.fromJson(
        item as Map<String, dynamic>,
      );
      // Link to local course if found
      final foundCourse = allCourses.firstWhere(
        (c) => c.id.toLowerCase() == rec.courseId.toLowerCase(),
        orElse: () => allCourses.firstWhere(
          (c) => c.title.toLowerCase().contains(rec.courseId.toLowerCase()),
          orElse: () => allCourses.first,
        ),
      );
      return rec.copyWith(course: foundCourse);
    }).toList();

    // Sort by relevance percentage descending
    recommendations.sort(
      (a, b) => b.relevancePercentage.compareTo(a.relevancePercentage),
    );

    return SkillMatchResult(
      jobTitle: json['job_title'] as String? ?? 'Lowongan Pekerjaan',
      companyName: json['company_name'] as String? ?? 'Perusahaan',
      summary: json['summary'] as String? ?? '',
      requiredSkills: (json['required_skills'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      recommendedCourses: recommendations,
    );
  }

  Map<String, dynamic> toJson() => {
    'job_title': jobTitle,
    'company_name': companyName,
    'summary': summary,
    'required_skills': requiredSkills,
    'recommended_courses': recommendedCourses.map((c) => c.toJson()).toList(),
  };
}
