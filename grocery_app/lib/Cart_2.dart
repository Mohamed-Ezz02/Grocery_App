import 'package:flutter/material.dart';

class Cart {
  String image;
  String title;
  String subTitle;
  String price;

  Cart({
    required this.image,
    required this.price,
    required this.subTitle,
    required this.title,
  });
}

List<Cart> allCarts = [
Cart(image: "assets/pepper.png",
 price: "\$4.99",
  subTitle: "1kg, Price",
   title: "Bell Pepper Red",),
   Cart(image: "assets/egg.png",
 price: "\$1.99",
  subTitle: "4pcs, Price",
   title: "Egg Chicken Red",),
   Cart(image: "assets/banana.png",
 price: "\$3.00",
  subTitle: "12kg, Price",
   title: "Organic Bananas",),
   Cart(image: "assets/Genger.png",
 price: "\$2.99",
  subTitle: "250gm, Price",
   title: "Ginger",)


];