import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';
import '../../widgets/simple_line_chart.dart';

class EngineScreen extends StatelessWidget {
  const EngineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 28),

          const Padding(
            padding: EdgeInsets.only(left: 42),
            child: Text(
              'Thời gian đề nổ trung bình',
              style: TextStyle(fontSize: 16, color: Colors.red),
            ),
          ),

          const SizedBox(height: 8),

          const ChartRow(label: 'Ngày', color: Colors.blue),

          const SizedBox(height: 4),

          const ChartRow(label: 'Tháng', color: Colors.black),

          const SizedBox(height: 18),

          const Padding(
            padding: EdgeInsets.only(left: 42),
            child: Text(
              'Thời gian động cơ hoạt động',
              style: TextStyle(fontSize: 16, color: Colors.red),
            ),
          ),

          const SizedBox(height: 8),

          const ChartRow(label: 'Ngày', color: Colors.blue),

          const SizedBox(height: 4),

          const ChartRow(label: 'Tháng', color: Colors.black),

          const SizedBox(height: 14),

          const Text(
            'Chú thích: Nhiệt độ tăng ....',
            style: TextStyle(fontSize: 15, color: Colors.black),
          ),

          const SizedBox(height: 78),

          const BottomTextMenu(),
        ],
      ),
    );
  }
}
