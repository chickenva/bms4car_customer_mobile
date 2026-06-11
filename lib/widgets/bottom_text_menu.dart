import 'package:flutter/material.dart';

class BottomTextMenu extends StatelessWidget {
  final bool showHome;

  const BottomTextMenu({super.key, this.showHome = true});

  void goToPage(BuildContext context, String routeName) {
    Navigator.of(context).pushNamedAndRemoveUntil(routeName, (route) => false);
  }

  Widget buildMenuText({
    required BuildContext context,
    required String title,
    required String routeName,
  }) {
    return InkWell(
      onTap: () {
        goToPage(context, routeName);
      },
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (showHome) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildMenuText(
            context: context,
            title: 'Cài đặt',
            routeName: '/settings',
          ),
          buildMenuText(
            context: context,
            title: 'Về trang chính',
            routeName: '/home',
          ),
          buildMenuText(
            context: context,
            title: 'Trợ giúp',
            routeName: '/help',
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        buildMenuText(
          context: context,
          title: 'Cài đặt',
          routeName: '/settings',
        ),
        buildMenuText(context: context, title: 'Trợ giúp', routeName: '/help'),
      ],
    );
  }
}
