import 'package:flutter/material.dart';

import '../models/menu_group.dart';
import '../widgets/app_header.dart';
import '../widgets/warning_bar.dart';
import '../widgets/app_drawer.dart';

import 'home/home_screen.dart';
import 'quality/quality_screen.dart';
import 'capacity/capacity_screen.dart';
import 'resistance/resistance_screen.dart';
import 'voltage/voltage_screen.dart';
import 'temperature/temperature_screen.dart';
import 'engine/engine_screen.dart';
import 'charger/charger_screen.dart';
import 'history/history_screen.dart';

class MainScreen extends StatefulWidget {
  final String initialTitle;
  final Widget initialScreen;

  const MainScreen({
    super.key,
    this.initialTitle = 'Màn hình chính',
    this.initialScreen = const HomeScreen(),
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late String currentTitle;
  late Widget currentScreen;

  late final List<MenuGroup> menuItems = [
    const MenuGroup(
      title: 'Chất lượng ắc quy',
      icon: Icons.verified,
      screen: QualityScreen(),
    ),
    const MenuGroup(
      title: 'Dung lượng ắc quy',
      icon: Icons.battery_full,
      screen: CapacityScreen(),
    ),
    const MenuGroup(
      title: 'Nội trở',
      icon: Icons.speed,
      screen: ResistanceScreen(),
    ),
    const MenuGroup(
      title: 'Điện áp',
      icon: Icons.bolt,
      screen: VoltageScreen(),
    ),
    const MenuGroup(
      title: 'Nhiệt độ ắc quy',
      icon: Icons.thermostat,
      screen: TemperatureScreen(),
    ),
    const MenuGroup(
      title: 'Đề nổ / Động cơ',
      icon: Icons.car_repair,
      screen: EngineScreen(),
    ),
    const MenuGroup(
      title: 'Chất lượng bộ sạc',
      icon: Icons.charging_station,
      screen: ChargerScreen(),
    ),
    const MenuGroup(
      title: 'Lịch sử sử dụng',
      icon: Icons.history,
      screen: HistoryScreen(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    currentTitle = widget.initialTitle;
    currentScreen = widget.initialScreen;
  }

  void openScreen(MenuGroup item) {
    setState(() {
      currentTitle = item.title;
      currentScreen = item.screen;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: AppDrawer(
        menuItems: menuItems,
        currentTitle: currentTitle,
        onSelectScreen: openScreen,
      ),
      backgroundColor: const Color(0xFFE7E7E7),
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),
            const WarningBar(),
            Expanded(child: currentScreen),
          ],
        ),
      ),
    );
  }
}
