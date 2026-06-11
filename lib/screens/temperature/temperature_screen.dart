import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';
import '../../widgets/simple_line_chart.dart';

class TemperatureScreen extends StatelessWidget {
  const TemperatureScreen({super.key});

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
              width: 205,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blueGrey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.thermostat, size: 32, color: Colors.red),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'NHIỆT ĐỘ',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        Text(
                          '45 oC',
                          style: TextStyle(fontSize: 14, color: Colors.red),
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
            'Biểu đồ nhiệt ắc quy',
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),

          const SizedBox(height: 10),

          const ChartRow(label: 'Ngày', color: Colors.blue),

          const SizedBox(height: 120),

          const Text(
            'Chú thích: Nhiệt độ tăng ....',
            style: TextStyle(fontSize: 15, color: Colors.black),
          ),

          const SizedBox(height: 86),

          const BottomTextMenu(),
        ],
      ),
    );
  }
}
