import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

class GoogleLogo extends StatelessWidget {
  final double size;

  const GoogleLogo({super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: GoogleLogoPainter(),
      ),
    );
  }
}

class GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final paint = Paint()..style = PaintingStyle.fill;

    // Blue
    paint.color = const Color(0xFF4285F4);
    final bluePath = Path()
      ..moveTo(w * 0.98, h * 0.5)
      ..cubicTo(w * 0.98, h * 0.44, w * 0.97, h * 0.38, w * 0.96, h * 0.33)
      ..lineTo(w * 0.5, h * 0.33)
      ..lineTo(w * 0.5, h * 0.52)
      ..lineTo(w * 0.78, h * 0.52)
      ..cubicTo(w * 0.76, h * 0.62, w * 0.70, h * 0.71, w * 0.62, h * 0.77)
      ..lineTo(w * 0.62, h * 0.94)
      ..lineTo(w * 0.86, h * 0.78)
      ..cubicTo(w * 0.94, h * 0.70, w * 0.98, h * 0.60, w * 0.98, h * 0.5)
      ..close();
    canvas.drawPath(bluePath, paint);

    // Green
    paint.color = const Color(0xFF34A853);
    final greenPath = Path()
      ..moveTo(w * 0.5, h * 0.98)
      ..cubicTo(w * 0.64, h * 0.98, w * 0.76, h * 0.93, w * 0.86, h * 0.83)
      ..lineTo(w * 0.64, h * 0.66)
      ..cubicTo(w * 0.60, h * 0.69, w * 0.55, h * 0.72, w * 0.5, h * 0.72)
      ..cubicTo(w * 0.37, h * 0.72, w * 0.26, h * 0.63, w * 0.22, h * 0.51)
      ..lineTo(w * 0.05, h * 0.64)
      ..cubicTo(w * 0.14, h * 0.84, w * 0.30, h * 0.98, w * 0.5, h * 0.98)
      ..close();
    canvas.drawPath(greenPath, paint);

    // Yellow
    paint.color = const Color(0xFFFBBC05);
    final yellowPath = Path()
      ..moveTo(w * 0.22, h * 0.51)
      ..cubicTo(w * 0.21, h * 0.47, w * 0.20, h * 0.43, w * 0.20, h * 0.39)
      ..cubicTo(w * 0.20, h * 0.35, w * 0.21, h * 0.31, w * 0.22, h * 0.27)
      ..lineTo(w * 0.05, h * 0.14)
      ..cubicTo(w * 0.02, h * 0.22, 0, h * 0.30, 0, h * 0.39)
      ..cubicTo(0, h * 0.48, w * 0.02, h * 0.56, w * 0.05, h * 0.64)
      ..lineTo(w * 0.22, h * 0.51)
      ..close();
    canvas.drawPath(yellowPath, paint);

    // Red
    paint.color = const Color(0xFFEA4335);
    final redPath = Path()
      ..moveTo(w * 0.5, h * 0.02)
      ..cubicTo(w * 0.64, h * 0.02, w * 0.75, h * 0.07, w * 0.84, h * 0.15)
      ..lineTo(w * 0.67, h * 0.32)
      ..cubicTo(w * 0.62, h * 0.28, w * 0.57, h * 0.26, w * 0.5, h * 0.26)
      ..cubicTo(w * 0.37, h * 0.26, w * 0.26, h * 0.35, w * 0.22, h * 0.47)
      ..lineTo(w * 0.05, h * 0.34)
      ..cubicTo(w * 0.14, h * 0.14, w * 0.30, h * 0.02, w * 0.5, h * 0.02)
      ..close();
    canvas.drawPath(redPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FacebookLogo extends StatelessWidget {
  final double size;

  const FacebookLogo({super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.facebook,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        'f',
        style: GoogleFonts.plusJakartaSans(
          color: Colors.white,
          fontSize: size * 0.75,
          fontWeight: FontWeight.w900,
          height: 1.1,
        ),
      ),
    );
  }
}
