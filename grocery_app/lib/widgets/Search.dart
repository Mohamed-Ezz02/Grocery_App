import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  final String hintItem;
  const new({super.key,required this.hintItem});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: Color(0xff181B19),
      decoration: InputDecoration(
        fillColor: Color(0xffF2F3F2),
        filled: true,
        prefixIcon: Icon(Icons.search, color: Color(0xff181B19)),
        hintText: hintItem,
        hintStyle: TextStyle(
          fontWeight: FontWeight(600),
          color: Color(0xff7C7C7C),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }
}