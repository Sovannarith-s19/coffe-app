import 'package:coffee_ui_app/view/home_page.dart';
import 'package:coffee_ui_app/view/menu_page.dart';
import 'package:coffee_ui_app/view/cart_page.dart';
import 'package:coffee_ui_app/view/profile_page.dart';
import 'package:flutter/material.dart';

class App extends StatefulWidget {
  const new({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int selectedIndex = 0;
  List<Widget> screens = [HomePage(), MenuPage(), CartPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        indicatorColor: Colors.green[700],
        selectedIndex: selectedIndex,

        // indicatorColor: Colors.black,
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: "Home"),
          NavigationDestination(icon: Icon(Icons.menu), label: "Menu"),
          NavigationDestination(icon: Icon(Icons.card_travel), label: "Card"),
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
      body: screens[selectedIndex],
    );
  }
}
