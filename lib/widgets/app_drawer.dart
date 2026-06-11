import 'package:flutter/material.dart';
import '../models/menu_group.dart';

class AppDrawer extends StatelessWidget {
  final List<MenuGroup> menuItems;
  final String currentTitle;
  final Function(MenuGroup item) onSelectScreen;

  const AppDrawer({
    super.key,
    required this.menuItems,
    required this.currentTitle,
    required this.onSelectScreen,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF5F5F5),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.red,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'BMS4car',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Danh mục chức năng',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  final bool isSelected = item.title == currentTitle;

                  return ListTile(
                    leading: Icon(
                      item.icon,
                      color: isSelected ? Colors.red : Colors.black87,
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        color: isSelected ? Colors.red : Colors.black87,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    onTap: () {
                      onSelectScreen(item);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
