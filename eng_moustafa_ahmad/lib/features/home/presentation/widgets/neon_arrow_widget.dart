import 'package:flutter/material.dart';

class NeonArrow extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const NeonArrow({
    super.key,
    this.width = 40,
    this.height = 40,
    this.color = Colors.blueAccent,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _NeonArrowPainter(color: color),
    );
  }
}

class _NeonArrowPainter extends CustomPainter {
  final Color color;

  _NeonArrowPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10); // neon glow

    final path = Path();
    path.moveTo(0, size.height * 0.5);
    path.lineTo(size.width * 0.6, 0);
    path.moveTo(0, size.height * 0.5);
    path.lineTo(size.width * 0.6, size.height);
    path.moveTo(size.width * 0.6, 0);
    path.lineTo(size.width * 0.6, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
