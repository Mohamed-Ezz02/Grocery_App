import 'package:flutter/material.dart';

class Cart_2 {
  String image;
  String title;
  String subTitle;
  String price;

  Cart_2({
    required this.image,
    required this.price,
    required this.subTitle,
    required this.title,
  });
}

List<Cart_2> allCarts = [
Cart_2(image: "assets/pepper.png",
 price: "\$4.99",
  subTitle: "1kg, Price",
   title: "Bell Pepper Red",),
   Cart_2(image: "assets/egg.png",
 price: "\$1.99",
  subTitle: "4pcs, Price",
   title: "Egg Chicken Red",),
   Cart_2(image: "assets/banana.png",
 price: "\$3.00",
  subTitle: "12kg, Price",
   title: "Organic Bananas",),
   Cart_2(image: "assets/Genger.png",
 price: "\$2.99",
  subTitle: "250gm, Price",
   title: "Ginger",)


];