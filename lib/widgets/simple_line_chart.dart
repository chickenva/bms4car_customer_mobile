import 'package:flutter/material.dart';

class ChartRow extends StatelessWidget {
  final String label;
  final Color color;

  const ChartRow({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: color),
          ),
        ),
        Expanded(
          child: SizedBox(
            height: 70,
            child: CustomPaint(painter: SimpleLineChartPainter(color: color)),
          ),
        ),
      ],
    );
  }
}

class SimpleLineChartPainter extends CustomPainter {
  final Color color;

  SimpleLineChartPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final path = Path();

    path.moveTo(size.width * 0.05, size.height * 0.75);
    path.cubicTo(
      size.width * 0.18,
      size.height * 0.20,
      size.width * 0.28,
      size.height * 0.12,
      size.width * 0.42,
      size.height * 0.18,
    );
    path.cubicTo(
      size.width * 0.58,
      size.height * 0.24,
      size.width * 0.68,
      size.height * 0.30,
      size.width * 0.82,
      size.height * 0.24,
    );
    path.cubicTo(
      size.width * 0.90,
      size.height * 0.20,
      size.width * 0.95,
      size.height * 0.22,
      size.width,
      size.height * 0.22,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SimpleLineChartPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
