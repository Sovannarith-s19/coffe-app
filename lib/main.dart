import 'package:coffee_ui_app/view/app.dart';
import 'package:coffee_ui_app/view/favourite_page.dart';
import 'package:coffee_ui_app/view/home_page.dart';
import 'package:coffee_ui_app/view/menu_page.dart';
import 'package:coffee_ui_app/view/cart_page.dart';
import 'package:coffee_ui_app/view/payment_page.dart';
import 'package:coffee_ui_app/view/profile_page.dart';
import 'package:coffee_ui_app/view/starting_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/start",
      routes: {
        "/start": (context) => StartingPage(),
        "/app": (context) => App(),
        "/home": (context) => HomePage(),
        "/menu": (context) => MenuPage(),
        "/cart": (context) => CartPage(),
        "/profile": (context) => ProfilePage(),
        "/payment":(context) => PaymentPage(),
        "/favourite":(context) => FavouritePage()
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
