import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),

          const Padding(
            padding: EdgeInsets.only(left: 70),
            child: Row(
              children: [
                Icon(Icons.history, size: 36, color: Colors.lightBlue),
                SizedBox(width: 10),
                Text(
                  'LỊCH SỬ SỬ DỤNG',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const Padding(
            padding: EdgeInsets.only(left: 52),
            child: Text(
              'Ngày lắp mới  ắc quy:',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
          ),

          const SizedBox(height: 22),

          const Padding(
            padding: EdgeInsets.only(left: 52),
            child: Text(
              'Ngày lắp cảm biến ắc quy:',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
          ),

          const SizedBox(height: 22),

          const Padding(
            padding: EdgeInsets.only(left: 52),
            child: Text(
              'Lịch bảo dưỡng xe:',
              style: TextStyle(fontSize: 16, color: Colors.blue),
            ),
          ),

          const SizedBox(height: 14),

          const Padding(
            padding: EdgeInsets.only(left: 52),
            child: Text(
              'Ngày thay nhớt xe, số km:',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
          ),

          const SizedBox(height: 18),

          const Padding(
            padding: EdgeInsets.only(left: 52),
            child: Text(
              'Ngày thay lốp xe, số km:',
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
          ),

          const SizedBox(height: 16),

          const Padding(
            padding: EdgeInsets.only(left: 84),
            child: Text(
              '…… Công cụ ghi chú việc thay phụ tùng, nhớt…',
              style: TextStyle(fontSize: 15, color: Colors.black),
            ),
          ),

          const SizedBox(height: 76),

          Container(
            margin: const EdgeInsets.only(left: 16),
            width: 30,
            height: 20,
            color: Colors.white,
          ),

          const SizedBox(height: 6),

          const Text(
            'Chú thích:',
            style: TextStyle(fontSize: 15, color: Colors.black),
          ),

          const SizedBox(height: 58),

          const BottomTextMenu(),
        ],
      ),
    );
  }
}
