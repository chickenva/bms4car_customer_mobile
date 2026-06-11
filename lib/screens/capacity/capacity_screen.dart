import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';

class CapacityScreen extends StatelessWidget {
  const CapacityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 105),

                  Center(
                    child: Container(
                      width: 235,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.blueGrey, width: 1.4),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          CustomPaint(
                            size: const Size(42, 24),
                            painter: BatteryIconPainter(),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'DUNG LƯỢNG',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '98%',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 185),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 22),
                    child: Text(
                      'Ghi chú: dung lượng ắc quy thấp có thể do bạn đang mở các '
                      'thiết bị điện tử trên xe trong khi động cơ đang tắt',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        height: 1.35,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  const BottomTextMenu(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class BatteryIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final borderPaint = Paint()
      ..color = Colors.black87
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.fill;

    final bodyRect = Rect.fromLTWH(
      0,
      size.height * 0.15,
      size.width * 0.82,
      size.height * 0.7,
    );

    final bodyRRect = RRect.fromRectAndRadius(
      bodyRect,
      const Radius.circular(2),
    );

    canvas.drawRRect(bodyRRect, borderPaint);

    final headRect = Rect.fromLTWH(
      size.width * 0.85,
      size.height * 0.35,
      size.width * 0.12,
      size.height * 0.3,
    );

    canvas.drawRect(headRect, borderPaint);

    final barWidth = size.width * 0.13;
    final barHeight = size.height * 0.48;
    final startY = size.height * 0.26;

    for (int i = 0; i < 4; i++) {
      final x = size.width * 0.08 + i * (barWidth + 3);

      final barRect = Rect.fromLTWH(x, startY, barWidth, barHeight);

      canvas.drawRect(barRect, fillPaint);
    }
  }

  @override
  bool shouldRepaint(covariant BatteryIconPainter oldDelegate) {
    return false;
  }
}
