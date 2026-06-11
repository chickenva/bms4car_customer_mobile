import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';
import '../../widgets/simple_line_chart.dart';

class QualityScreen extends StatelessWidget {
  const QualityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),

          Center(
            child: Container(
              width: 235,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blueGrey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.settings, size: 30, color: Colors.black),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ắc quy của bạn:',
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        Text(
                          'RẤT TỐT',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Biểu đồ chất lượng ắc quy',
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
            'Chú ý: nếu ắc quy của bạn là loại có thể châm dung dịch '
            'thì hãy châm vào nếu kiểm tra thấy DD bị thiếu, khi đó '
            'báo cáo về chất lượng Ắc quy có thể thay đổi',
            style: TextStyle(fontSize: 15, color: Colors.black, height: 1.35),
          ),

          const SizedBox(height: 28),

          const BottomTextMenu(),
        ],
      ),
    );
  }
}
