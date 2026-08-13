import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class WaveformIcon extends StatelessWidget {
  const WaveformIcon({super.key, this.size = 88});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF1A1A1A),
          border: Border.all(color: const Color(0xFF2C2C2C)),
          boxShadow: [
            BoxShadow(
              color: AppColors.lavender.withValues(alpha: 0.12),
              blurRadius: 24,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(size * 0.26),
          child: const CustomPaint(painter: _WaveformPainter()),
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  const _WaveformPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.lavender
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    const bars = [0.35, 0.55, 0.95, 0.62, 0.42];
    final gap = size.width / bars.length;
    for (var i = 0; i < bars.length; i++) {
      final x = gap * i + gap / 2;
      final h = size.height * bars[i];
      canvas.drawLine(
        Offset(x, size.height / 2 - h / 2),
        Offset(x, size.height / 2 + h / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SparkleCluster extends StatelessWidget {
  const SparkleCluster({super.key, this.size = 42});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _SparklePainter()),
    );
  }
}

class _SparklePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFF4EEF9), AppColors.lavender],
      ).createShader(Offset.zero & size);

    void star(Offset c, double s) {
      final path = Path();
      for (var i = 0; i < 8; i++) {
        final r = i.isEven ? s : s * 0.38;
        final a = -math.pi / 2 + (math.pi / 4) * i;
        final p = Offset(c.dx + math.cos(a) * r, c.dy + math.sin(a) * r);
        if (i == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      path.close();
      canvas.drawPath(path, paint);
    }

    star(
      Offset(size.width * 0.50, size.height * 0.38),
      size.shortestSide * 0.28,
    );
    star(
      Offset(size.width * 0.22, size.height * 0.62),
      size.shortestSide * 0.16,
    );
    star(
      Offset(size.width * 0.78, size.height * 0.70),
      size.shortestSide * 0.12,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SmokePainter extends CustomPainter {
  const SmokePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18)
      ..color = const Color(0xFF8A8A8A).withValues(alpha: 0.18);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.3, size.height * 0.75),
        width: size.width * 0.7,
        height: size.height * 0.55,
      ),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.75, size.height * 0.55),
        width: size.width * 0.55,
        height: size.height * 0.45,
      ),
      paint..color = const Color(0xFFBDBDBD).withValues(alpha: 0.12),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PracticePenIcon extends StatelessWidget {
  const PracticePenIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: const BoxDecoration(
        color: Color(0xFF111111),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.edit_note_rounded,
        color: AppColors.textPrimary,
        size: 28,
      ),
    );
  }
}
