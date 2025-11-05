import 'package:flutter/material.dart';
import 'dart:math' as math;

class CertificatePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // Draw decorative dots
    _drawDecorativeDots(canvas, size);

    // Draw certificate/document
    _drawCertificate(canvas, centerX, centerY);

    // Draw green badge
    _drawBadge(canvas, centerX + 60, centerY - 40);

    // Draw decorative stars
    _drawStars(canvas, size);
  }

  void _drawDecorativeDots(Canvas canvas, Size size) {
    final dotPaint = Paint()..style = PaintingStyle.fill;

    // Various colored dots around the illustration
    final dots = [
      {'x': size.width * 0.15, 'y': size.height * 0.25, 'color': Colors.black, 'size': 4.0},
      {'x': size.width * 0.85, 'y': size.height * 0.2, 'color': Colors.black, 'size': 4.0},
      {'x': size.width * 0.2, 'y': size.height * 0.7, 'color': Colors.black, 'size': 4.0},
      {'x': size.width * 0.8, 'y': size.height * 0.65, 'color': Colors.black, 'size': 4.0},
      {'x': size.width * 0.25, 'y': size.height * 0.45, 'color': Colors.orange.shade300, 'size': 5.0},
      {'x': size.width * 0.75, 'y': size.height * 0.75, 'color': Colors.orange.shade300, 'size': 5.0},
    ];

    for (var dot in dots) {
      dotPaint.color = dot['color'] as Color;
      canvas.drawCircle(
        Offset(dot['x'] as double, dot['y'] as double),
        dot['size'] as double,
        dotPaint,
      );
    }
  }

  void _drawCertificate(Canvas canvas, double centerX, double centerY) {
    // Shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.15)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final shadowRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX + 2, centerY + 4),
        width: 140,
        height: 100,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(shadowRect, shadowPaint);

    // Main certificate body (beige/cream color)
    final certPaint = Paint()
      ..color = const Color(0xFFFFF4E6)
      ..style = PaintingStyle.fill;

    final certRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX, centerY),
        width: 140,
        height: 100,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(certRect, certPaint);

    // Certificate lines (text representation)
    final linePaint = Paint()
      ..color = const Color(0xFFD4A574)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw horizontal lines to represent text
    for (int i = 0; i < 6; i++) {
      final y = centerY - 30 + (i * 12);
      canvas.drawLine(
        Offset(centerX - 50, y),
        Offset(centerX + 50, y),
        linePaint,
      );
    }

    // Certificate border
    final borderPaint = Paint()
      ..color = const Color(0xFFD4A574)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawRRect(certRect, borderPaint);

    // Dark accent on left side
    final accentPaint = Paint()
      ..color = const Color(0xFF4A4A4A)
      ..style = PaintingStyle.fill;

    final accentPath = Path()
      ..moveTo(centerX - 70, centerY - 50)
      ..lineTo(centerX - 60, centerY - 50)
      ..lineTo(centerX - 60, centerY + 50)
      ..lineTo(centerX - 70, centerY + 50)
      ..close();

    canvas.drawPath(accentPath, accentPaint);
  }

  void _drawBadge(Canvas canvas, double x, double y) {
    // Green circular badge
    final badgePaint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(x, y), 20, badgePaint);

    // Badge border
    final borderPaint = Paint()
      ..color = const Color(0xFF2E7D32)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(Offset(x, y), 20, borderPaint);

    // Ribbon tails
    final ribbonPaint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..style = PaintingStyle.fill;

    final ribbon1 = Path()
      ..moveTo(x - 8, y + 15)
      ..lineTo(x - 8, y + 35)
      ..lineTo(x - 3, y + 28)
      ..lineTo(x + 2, y + 35)
      ..lineTo(x + 2, y + 15)
      ..close();

    canvas.drawPath(ribbon1, ribbonPaint);

    // Inner circle (lighter green)
    final innerPaint = Paint()
      ..color = const Color(0xFF66BB6A)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(x, y), 12, innerPaint);
  }

  void _drawStars(Canvas canvas, Size size) {
    // Orange star (left side)
    _drawStar(canvas, size.width * 0.18, size.height * 0.35, 
              const Color(0xFFFF9800), 12);

    // Pink star (right side)
    _drawStar(canvas, size.width * 0.82, size.height * 0.55, 
              const Color(0xFFFF4081), 14);

    // Small orange star (bottom left)
    _drawStar(canvas, size.width * 0.28, size.height * 0.72, 
              const Color(0xFFFF9800), 10);
  }

  void _drawStar(Canvas canvas, double x, double y, Color color, double size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    const points = 6;
    final angle = (math.pi * 2) / points;

    for (int i = 0; i < points; i++) {
      final outerRadius = size;
      final innerRadius = size / 2.5;

      // Outer point
      final outerX = x + outerRadius * math.cos(i * angle - math.pi / 2);
      final outerY = y + outerRadius * math.sin(i * angle - math.pi / 2);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }

      // Inner point
      final innerX = x + innerRadius * math.cos((i + 0.5) * angle - math.pi / 2);
      final innerY = y + innerRadius * math.sin((i + 0.5) * angle - math.pi / 2);
      path.lineTo(innerX, innerY);
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
