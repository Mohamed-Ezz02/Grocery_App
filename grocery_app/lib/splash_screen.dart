import 'package:flutter/material.dart';
import 'package:grocery_app/bottom_nav_bar_screen.dart';
import 'package:grocery_app/welcom_first_screen.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    nextPage();
    super.initState();
  }

  void nextPage() {
    Future.delayed(Duration(seconds: 10), () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return WelcomFirstScreen(); 
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff53B175),
      body: Container(child: Center(child: Image.asset("assets/logo.png"))),
    );
  }
}