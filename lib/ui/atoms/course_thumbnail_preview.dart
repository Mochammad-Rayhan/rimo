import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CourseThumbnailPreview extends StatelessWidget {
  final String title;
  final String language;
  final String? imageAsset;

  const CourseThumbnailPreview({
    super.key,
    required this.title,
    this.language = 'Python',
    this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    if (imageAsset != null && imageAsset!.isNotEmpty) {
      return Container(
        height: 110,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFF0F172A),
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          imageAsset!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: 110,
          errorBuilder: (context, error, stackTrace) => _buildCodeFallback(),
        ),
      );
    }

    return _buildCodeFallback();
  }

  Widget _buildCodeFallback() {
    return Container(
      height: 110,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A), // Dark slate / code editor BG
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Background Code Editor Lines
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Window dots
                  Row(
                    children: [
                      _dot(const Color(0xFFEF4444)),
                      const SizedBox(width: 5),
                      _dot(const Color(0xFFF59E0B)),
                      const SizedBox(width: 5),
                      _dot(const Color(0xFF10B981)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          language,
                          style: GoogleFonts.firaCode(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF93C5FD),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Code lines preview
                  _buildCodeLine('1', 'import pandas as pd', const Color(0xFFF472B6)),
                  _buildCodeLine('2', 'data = pd.DataFrame(df)', const Color(0xFF60A5FA)),
                  _buildCodeLine('3', 'analysis = data.analyze()', const Color(0xFF34D399)),
                ],
              ),
            ),
          ),

          // Subtle gradient overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    const Color(0xFF0F172A).withValues(alpha: 0.6),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildCodeLine(String lineNum, String code, Color codeColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 14,
            child: Text(
              lineNum,
              style: GoogleFonts.firaCode(
                fontSize: 9,
                color: const Color(0xFF475569),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              code,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.firaCode(
                fontSize: 9.5,
                fontWeight: FontWeight.w500,
                color: codeColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
