import 'package:flutter/material.dart';

class CustomClick extends StatelessWidget {
  final String title;
  final Color color;
  final Color colorfont;
  const CustomClick({super.key, required this.title,required this.color,required this.colorfont});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 25, horizontal: 114),
      margin: EdgeInsets.symmetric(vertical: 17),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: colorfont,
          fontWeight: FontWeight(600),
          fontSize: 18,
        ),
      ),
    );
  }
}