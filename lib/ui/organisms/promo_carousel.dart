import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/promo_banner_model.dart';
import '../atoms/promo_indicator_dot.dart';
import '../molecules/promo_banner_card.dart';

class PromoCarousel extends StatefulWidget {
  final List<PromoBannerModel> banners;
  final ValueChanged<PromoBannerModel>? onBannerTap;

  const PromoCarousel({
    super.key,
    required this.banners,
    this.onBannerTap,
  });

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  late final PageController _pageController;
  int _currentIndex = 0;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    if (widget.banners.length <= 1) return;

    _autoScrollTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) return;
      final nextIndex = (_currentIndex + 1) % widget.banners.length;
      _pageController.animateToPage(
        nextIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _onUserInteractionStart() {
    _autoScrollTimer?.cancel();
  }

  void _onUserInteractionEnd() {
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) return const SizedBox.shrink();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Carousel View
        SizedBox(
          height: 168,
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollStartNotification) {
                _onUserInteractionStart();
              } else if (notification is ScrollEndNotification) {
                _onUserInteractionEnd();
              }
              return false;
            },
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.banners.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final banner = widget.banners[index];
                return PromoBannerCard(
                  banner: banner,
                  onTap: () => widget.onBannerTap?.call(banner),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Animated Page Indicator Dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.banners.length,
            (index) => PromoIndicatorDot(
              isActive: index == _currentIndex,
            ),
          ),
        ),
      ],
    );
  }
}
