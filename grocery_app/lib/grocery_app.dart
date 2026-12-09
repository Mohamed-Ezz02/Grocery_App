import 'package:flutter/material.dart';
import 'package:grocery_app/Product_Details.dart';
import 'package:grocery_app/splash_screen.dart';
import 'package:grocery_app/welcom_first_screen.dart';
import 'package:grocery_app/account_screen.dart';
import 'package:grocery_app/home_screen.dart';
import 'package:grocery_app/login_screen.dart';
import 'package:grocery_app/explore_screen.dart';
import 'package:grocery_app/explore_screen2.dart';
import 'package:grocery_app/screen2.dart';
import 'package:grocery_app/bottom_nav_bar_screen.dart';
class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}