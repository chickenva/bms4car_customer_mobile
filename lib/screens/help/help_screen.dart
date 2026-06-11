import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  Widget buildHelpLine(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, color: Colors.black, height: 1.35),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 40, 28, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.help_outline, size: 36, color: Colors.black),
                        SizedBox(width: 10),
                        Text(
                          'TRỢ GIÚP',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 42),

                  const Text(
                    'Hướng dẫn sử dụng',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 18),

                  buildHelpLine(
                    '1. Luôn bật Wifi / Bluetooth trước khi sử dụng app.',
                  ),
                  buildHelpLine(
                    '2. Vào Cài đặt để kiểm tra trạng thái kết nối.',
                  ),
                  buildHelpLine(
                    '3. Vào từng mục để xem thông tin ắc quy, điện áp, nhiệt độ, bộ sạc và lịch sử sử dụng.',
                  ),
                  buildHelpLine(
                    '4. Nếu app có cảnh báo, hãy kiểm tra lại ắc quy hoặc liên hệ kỹ thuật.',
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'Hotline:',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Đang cập nhật...',
                    style: TextStyle(fontSize: 17, color: Colors.red),
                  ),

                  const SizedBox(height: 90),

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
