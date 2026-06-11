import 'package:flutter/material.dart';

import '../../widgets/bottom_text_menu.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget buildSettingRow({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16, color: Colors.blue),
            ),
          ),
        ],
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
                        Icon(Icons.settings, size: 36, color: Colors.black),
                        SizedBox(width: 10),
                        Text(
                          'CÀI ĐẶT',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 42),

                  buildSettingRow(label: 'Wifi name:', value: 'Chưa kết nối'),

                  buildSettingRow(label: 'Kết nối:', value: 'Wifi / Bluetooth'),

                  buildSettingRow(
                    label: 'Trạng thái:',
                    value: 'Đang chờ kết nối...',
                  ),

                  const SizedBox(height: 22),

                  Center(
                    child: Container(
                      width: 170,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.blueGrey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'KẾT NỐI',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 80),

                  const Text(
                    'Chú thích: Hãy bật Wifi / Bluetooth trước khi kết nối với thiết bị.',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      height: 1.35,
                    ),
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
