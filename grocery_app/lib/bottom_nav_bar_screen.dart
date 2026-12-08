
import 'package:flutter/material.dart';
import 'package:grocery_app/Cart_screen.dart';
import 'package:grocery_app/Favourite_screen.dart';
import 'package:grocery_app/account_screen.dart';
import 'package:grocery_app/explore_screen.dart';
import 'package:grocery_app/home_screen.dart';
import 'package:grocery_app/login_screen.dart';


class BottomNavBarScreen extends StatefulWidget {
const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int currentIndex =0;
  List<Widget> screens=[
    HomeScreen(),
    ExploreScreen(),
    CartScreen(),
    FavouriteScreen(),
    AccountScreen()
];
@override
Widget build (BuildContext context) {
return Scaffold(
body: screens [currentIndex],
bottomNavigationBar: BottomNavigationBar(
  onTap: (index){
    setState(() {
      
      currentIndex = index;
      });
   },

   selectedItemColor:Color(0xff53B175),
   currentIndex: currentIndex,
   type: BottomNavigationBarType.fixed
   ,items:[


BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
BottomNavigationBarItem(icon: Icon(Icons.list), label: "Explore"),
BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
BottomNavigationBarItem(icon: Icon (Icons.favorite), label: "Favorit"),
BottomNavigationBarItem(icon: Icon (Icons.person), label: "Account"),

]), // BottomNavigationBar
); // Scaffold
}
}