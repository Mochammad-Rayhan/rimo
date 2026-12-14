import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

/// A dashed-border upload area for job information images.
/// Displays an upload icon or preview, instruction text, and file size hint.
class AiUploadArea extends StatelessWidget {
  final VoidCallback? onTap;
  final VoidCallback? onClear;
  final String? selectedFileName;
  final String? selectedFilePath;
  final Uint8List? selectedImageBytes;
  final bool isEnabled;

  const AiUploadArea({
    super.key,
    this.onTap,
    this.onClear,
    this.selectedFileName,
    this.selectedFilePath,
    this.selectedImageBytes,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasFile = selectedFileName != null && selectedFileName!.isNotEmpty;

    return Opacity(
      opacity: isEnabled ? 1.0 : 0.45,
      child: GestureDetector(
        onTap: isEnabled ? onTap : null,
        child: CustomPaint(
          painter: _DashedBorderPainter(
            color: hasFile
                ? AppColors.primary
                : (isEnabled ? const Color(0xFFBFD4F2) : const Color(0xFFD1D5DB)),
            strokeWidth: 1.5,
            dashWidth: 6,
            dashGap: 4,
            radius: 12,
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            decoration: BoxDecoration(
              color: hasFile
                  ? AppColors.primarySoft.withValues(alpha: 0.5)
                  : (isEnabled ? const Color(0xFFEBF2FC) : const Color(0xFFF3F4F6)),
              borderRadius: BorderRadius.circular(12),
            ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasFile && selectedImageBytes != null) ...[
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.memory(
                        selectedImageBytes!,
                        height: 100,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    if (onClear != null)
                      GestureDetector(
                        onTap: onClear,
                        child: Container(
                          margin: const EdgeInsets.all(6),
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
              ] else ...[
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: hasFile
                        ? AppColors.primaryLight
                        : const Color(0xFFD6E4F7),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    hasFile ? Icons.check_circle_rounded : Icons.cloud_upload_outlined,
                    color: hasFile ? AppColors.primary : const Color(0xFF8BADD4),
                    size: 24,
                  ),
                ),
                const SizedBox(height: 10),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      hasFile ? selectedFileName! : 'Klik untuk upload gambar',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: hasFile ? AppColors.primary : AppColors.textMuted,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (hasFile && selectedImageBytes == null && onClear != null) ...[
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: onClear,
                      child: const Icon(
                        Icons.cancel_rounded,
                        size: 18,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'PNG, JPG atau WEBP (Maks. 5 MB)',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSubtle,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
}

/// Custom painter for dashed rounded rectangle border
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashGap;
  final double radius;

  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashGap,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );

    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics();

    for (final metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final nextDash = distance + dashWidth;
        canvas.drawPath(
          metric.extractPath(distance, nextDash.clamp(0, metric.length)),
          paint,
        );
        distance = nextDash + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashGap != dashGap;
  }
}
