import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';
import '../../widgets/simple_line_chart.dart';

class ResistanceScreen extends StatelessWidget {
  const ResistanceScreen({super.key});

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
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blueGrey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 30,
                    alignment: Alignment.center,
                    color: const Color(0xFF5FA6DA),
                    child: const Icon(
                      Icons.monitor_heart,
                      size: 28,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'NỘI TRỞ',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        Text(
                          '2,34ohm',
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
            'Biểu đồ dung lượng ắc quy',
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),

          const SizedBox(height: 10),

          const ChartRow(label: 'Ngày', color: Colors.blue),

          const SizedBox(height: 16),

          const ChartRow(label: 'Tháng', color: Colors.black),

          const SizedBox(height: 16),

          const ChartRow(label: 'Năm', color: Colors.blue),

          const SizedBox(height: 18),

          const Text(
            'Chú thích: Nội trở (điện trở trong) là một chỉ số quan trọng '
            'để đánh giá chất lượng ắc quy, nội trở càng tăng thì chất '
            'lượng ắc quy càng giảm, hãy thử châm dung dịch nếu ắc-quy '
            'của bạn là loại có thể châm.',
            style: TextStyle(fontSize: 15, color: Colors.black, height: 1.35),
          ),

          const SizedBox(height: 28),

          const BottomTextMenu(),
        ],
      ),
    );
  }
}
