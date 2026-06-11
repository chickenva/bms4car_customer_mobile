import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';
import '../../widgets/simple_line_chart.dart';

class ChargerScreen extends StatelessWidget {
  const ChargerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),

          Center(
            child: Container(
              width: 290,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blueGrey, width: 1.4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.power, size: 36, color: Colors.black),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CHẤT LƯỢNG BỘ SẠC',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        Text(
                          'Xấu, nên thay',
                          style: TextStyle(fontSize: 15, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Biểu đồ chất lượng bộ sạc',
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),

          const SizedBox(height: 10),

          const ChartRow(label: 'Tuần', color: Colors.blue),

          const SizedBox(height: 16),

          const ChartRow(label: 'Tháng', color: Colors.black),

          const SizedBox(height: 16),

          const ChartRow(label: 'Năm', color: Colors.blue),

          const SizedBox(height: 18),

          const Text(
            'Chú thích: Chất lượng bộ sạc',
            style: TextStyle(fontSize: 15, color: Colors.black),
          ),

          const SizedBox(height: 74),

          const BottomTextMenu(),
        ],
      ),
    );
  }
}
