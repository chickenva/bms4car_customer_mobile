import 'package:flutter/material.dart';

class MenuGroup {
  final String title;
  final IconData icon;
  final Widget screen;

  const MenuGroup({
    required this.title,
    required this.icon,
    required this.screen,
  });
}
