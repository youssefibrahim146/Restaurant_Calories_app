import 'package:flutter/material.dart';

class WavyBackground extends StatelessWidget {
  final double height;

  const WavyBackground({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(MediaQuery.of(context).size.width, height),
      painter: WavyPainter(),
    );
  }
}

class WavyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFE4F5E3);
    final path = Path();

    path.moveTo(0, 0);

    path.lineTo(0, size.height * 0.78);

    path.quadraticBezierTo(
      size.width * 0.3,
      size.height * 0.98,
      size.width * 0.55,
      size.height,
    );

    path.lineTo(size.width, size.height);

    path.lineTo(size.width, size.height * 0.32);

    path.arcToPoint(
      Offset(size.width * 0.6, 0),
      radius: Radius.elliptical(size.width, size.height * 0.6),
      clockwise: true,
    );

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
