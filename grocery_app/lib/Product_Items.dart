import 'package:flutter/material.dart';
import 'package:grocery_app/Beverage.dart';
import 'package:grocery_app/Explore_screen2.dart';

class Product_Items {
  String title;
  String image;
  Color color;
  Widget? page;

  Product_Items({required this.title, required this.image, required this.color,this.page});
}

List<Product_Items> allPoducts = [
  Product_Items(
    title: "Frash Fruits & Vegetable",
    image: ("assets/fruits.png"),

    color: Color(0xff53B175),
  ),
  Product_Items(
    title: "Cooking Oil & Ghee",
    image: "assets/oil.png",
    color: Color(0xffF8A44C),
  ),
  Product_Items(
    title: "Meat & Fesh",
    image: "assets/meat.png",
    color: Color(0xffF7A593),
  ),
  Product_Items(
    title: "Bakery & Snacks",
    image: "assets/bekery.png",
    color: Color(0xffD3B0E0),
  ),
  Product_Items(
    title: "Dairy & Eggs",
    image: "assets/diary.png",
    color: Color(0xffFDE598),
    page: ExploreScreen2(),
  ),
  Product_Items(
    title: "Beverages",
    image: "assets/baverage.png",
    color: Color(0xffB7DFF5),
    page: Beverage(),
  ),
  Product_Items(
    title: "Beverages",
    image: "assets/baverage.png",
    color: Color(0xff836AF6),
    page: Beverage(),
  ),
  Product_Items(
    title: "Cooking Oil Ghee",
    image: "assets/oil.png",
    color: Color(0xffD73B77),
  ),
];