import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
    Color iconBackground = Colors.white,
    Color iconColor = Colors.black,
    Color valueColor = Colors.black,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: iconBackground,
              border: Border.all(color: Colors.grey),
            ),
            child: Icon(icon, size: 24, color: iconColor),
          ),
          const SizedBox(width: 18),
          SizedBox(
            width: 180,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.blue,
                fontSize: 16,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: valueColor, fontSize: 16, height: 1.25),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 22),

          Center(
            child: Container(
              width: 220,
              height: 72,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blueGrey, width: 1.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'CẢNH BÁO!',
                style: TextStyle(fontSize: 22, color: Colors.red),
              ),
            ),
          ),

          const SizedBox(height: 26),

          buildInfoRow(
            icon: Icons.verified,
            title: 'Chất lượng Ắc quy',
            value: 'Tốt /Khá tốt /Trung Bình/ Yếu (nên thay)',
          ),

          buildInfoRow(
            icon: Icons.battery_full,
            title: 'Dung lượng Ắc quy',
            value: '1',
            valueColor: Colors.blue,
          ),

          buildInfoRow(
            icon: Icons.monitor_heart,
            title: 'Nội trở (ohm)',
            value: '3.5',
            iconBackground: const Color(0xFF5FA6DA),
          ),

          buildInfoRow(
            icon: Icons.flash_on,
            title: 'Điện áp (V)',
            value: '12/13.5',
            valueColor: Colors.blue,
          ),

          buildInfoRow(
            icon: Icons.thermostat,
            title: 'Nhiệt độ ắc quy',
            value: '30oC',
            iconColor: Colors.red,
          ),

          buildInfoRow(
            icon: Icons.power_settings_new,
            title: 'Đề nổ / Động cơ',
            value: '',
            iconBackground: const Color(0xFF6BBE45),
          ),

          buildInfoRow(
            icon: Icons.charging_station,
            title: 'Chất lượng bộ sạc',
            value: 'Tốt /Khá tốt /Trung Bình/ Yếu (nên thay)',
          ),

          buildInfoRow(
            icon: Icons.history,
            title: 'Lịch sử sử dụng',
            value: '',
            iconBackground: const Color(0xFFD7EEF7),
          ),

          const SizedBox(height: 34),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: BottomTextMenu(showHome: false),
          ),
        ],
      ),
    );
  }
}
