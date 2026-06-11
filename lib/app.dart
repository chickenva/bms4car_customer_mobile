import 'package:flutter/material.dart';

import 'screens/main_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'screens/help/help_screen.dart';

class Bms4CarApp extends StatelessWidget {
  const Bms4CarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMS4Car Customer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE7E7E7),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      routes: {
        '/home': (context) => const MainScreen(
          initialTitle: 'Màn hình chính',
          initialScreen: HomeScreen(),
        ),
        '/settings': (context) => const MainScreen(
          initialTitle: 'Cài đặt',
          initialScreen: SettingsScreen(),
        ),
        '/help': (context) => const MainScreen(
          initialTitle: 'Trợ giúp',
          initialScreen: HelpScreen(),
        ),
      },
    );
  }
}
