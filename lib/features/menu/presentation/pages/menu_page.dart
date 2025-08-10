import 'package:feature_real_estate_app/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class MenuScreenPage extends StatefulWidget {
  const MenuScreenPage({super.key});

  @override
  State<MenuScreenPage> createState() => _MenuScreenPageState();
}

class _MenuScreenPageState extends State<MenuScreenPage> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> menuItems = [
    {"icon": Icons.home_outlined, "title": "Home", "route": "/home"},
    {"icon": Icons.person_outline, "title": "Profile", "route": "/profile"},
    {"icon": Icons.location_on_outlined, "title": "Nearby", "route": "/nearby"},
    {"divider": true},
    {"icon": Icons.bookmark_border_outlined, "title": "Bookmark", "route": "/bookmark"},
    {"icon": Icons.notifications_outlined, "title": "Notifications", "route": "/notifications"},
    {"icon": Icons.chat_bubble_outline_outlined, "title": "Message", "route": "/message"},
    {"divider": true},
    {"icon": Icons.settings_outlined, "title": "Setting", "route": "/settings"},
    {"icon": Icons.help_outline, "title": "Help", "route": "/help"},
    {"icon": Icons.logout_outlined, "title": "Logout", "route": "/logout"},
  ];

  void onMenuTap(int index, String route) {
    setState(() {
      selectedIndex = index;
    });
    ZoomDrawer.of(context)!.close();
    Navigator.pushNamed(context, route); // Or Get.toNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0,20,20,20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          GestureDetector(
            onTap: () => ZoomDrawer.of(context)!.close(),
            child: Padding(
              padding: EdgeInsets.all(ResponsiveHelper.getAdaptiveSpacing(context, 16)),
              child: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];
                if (item.containsKey("divider")) {
                  return const Divider(color: Colors.white);
                }

                bool isSelected = selectedIndex == index;

                return InkWell(
                  onTap: () => onMenuTap(index, item["route"]),
                  child: Container(
                    decoration: isSelected
                        ? BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.horizontal(right: Radius.circular(16))
                    )
                        : null,
                    child: ListTile(
                      leading: Icon(item["icon"],
                          color: isSelected ? Colors.blue : Colors.white),
                      title: Text(
                        item["title"],
                        style: TextStyle(
                          color: isSelected ? Colors.blue : Colors.white,
                          fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}