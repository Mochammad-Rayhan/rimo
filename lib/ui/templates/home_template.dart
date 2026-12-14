import 'package:flutter/material.dart';

class HomeTemplate extends StatelessWidget {
  final Widget header;
  final Widget heroSection;
  final Widget categoriesSection;
  final Widget recommendationSection;
  final Widget bottomNavigationBar;
  final Future<void> Function()? onRefresh;

  const HomeTemplate({
    super.key,
    required this.header,
    required this.heroSection,
    required this.categoriesSection,
    required this.recommendationSection,
    required this.bottomNavigationBar,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: onRefresh ?? () async {},
          color: const Color(0xFF2563EB),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),

                // 1. Header with Dynamic User Name
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: header,
                ),

                const SizedBox(height: 18),

                // 2. Dynamic Hero Section (AI Skill Match Card)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: heroSection,
                ),

                const SizedBox(height: 24),

                // 3. Learning Categories
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: categoriesSection,
                ),

                const SizedBox(height: 24),

                // 4. Recommendations for you (Course cards)
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: recommendationSection,
                ),

                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
