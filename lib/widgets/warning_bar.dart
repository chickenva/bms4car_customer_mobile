import 'package:flutter/material.dart';

class WarningBar extends StatelessWidget {
  const WarningBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      width: double.infinity,
      color: Colors.red,
      alignment: Alignment.center,
      child: const Text(
        'Hãy luôn bật wifi / Bluetooth để kết nối',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
