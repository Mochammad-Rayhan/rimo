import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../models/course_model.dart';
import '../molecules/course_recommendation_card.dart';

class CourseRecommendationSection extends StatelessWidget {
  final List<CourseModel> courses;
  final ValueChanged<CourseModel>? onCourseTap;
  final VoidCallback? onSeeAllTap;

  const CourseRecommendationSection({
    super.key,
    required this.courses,
    this.onCourseTap,
    this.onSeeAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                'Rekomendasi untukmu',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
            ),
            if (onSeeAllTap != null)
              GestureDetector(
                onTap: onSeeAllTap,
                child: Text(
                  'Lihat Semua',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 14),

        // Horizontal Course List
        SizedBox(
          height: 245,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: courses.length,
            separatorBuilder: (context, index) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final course = courses[index];
              return CourseRecommendationCard(
                course: course,
                onTap: () => onCourseTap?.call(course),
              );
            },
          ),
        ),
      ],
    );
  }
}
