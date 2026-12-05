import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/Custom_Click.dart';

class FilterScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.close)),
        centerTitle: true,
        title: Text("Filters", style: TextStyle(fontWeight: FontWeight(700))),
      ),

      body: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          color: Color(0xffF2F3F2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            Text(
              "Categories",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
            ),
            SizedBox(height: 25),
            CheckList(
              containercolor: Color.fromARGB(255, 42, 179, 92),
              iconColor: Color(0xffFCFCFC),
              title: "Eggs",
              titleColor: Color(0xff53B175),
            ),
            SizedBox(height: 25),
            CheckList(
              containercolor: Color(0xffF2F3F2),
              iconColor: Color(0xffF2F3F2),
              title: "Noodles & Pasta",
              titleColor: Color(0xff181725),
            ),
            SizedBox(height: 25),
            CheckList(
              containercolor: Color(0xffF2F3F2),
              iconColor: Color(0xffF2F3F2),
              title: "Chips & Crisps",
              titleColor: Color(0xff181725),
            ),
            SizedBox(height: 25),
            CheckList(
              containercolor: Color(0xffF2F3F2),
              iconColor: Color(0xffF2F3F2),
              title: "Fast Food",
              titleColor: Color(0xff181725),
            ),
            SizedBox(height: 40),
            Text(
              "Brand",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
            ),

            SizedBox(height: 25),
            CheckList(
              containercolor: Color.fromARGB(255, 42, 179, 92),
              iconColor: Color(0xffFCFCFC),
              title: "Individual Callection",
              titleColor: Color(0xff53B175),
            ),
            SizedBox(height: 25),

            CheckList(
              containercolor: Color(0xffF2F3F2),
              iconColor: Color(0xffF2F3F2),
              title: "Cocola",
              titleColor: Color(0xff181725),
            ),
            SizedBox(height: 25),
            CheckList(
              containercolor: Color(0xffF2F3F2),
              iconColor: Color(0xffF2F3F2),
              title: "Ifad",
              titleColor: Color(0xff181725),
            ),
            SizedBox(height: 25),
            CheckList(
              containercolor: Color(0xffF2F3F2),
              iconColor: Color(0xffF2F3F2),
              title: "Kazi Farmas",
              titleColor: Color(0xff181725),
            ),

            Spacer(),

            CustomClick(
              title: "Apply Filter",
              color: Color(0xff53B175),
              colorfont: Color(0xffFFF9FF),
            ),
          ],
        ),
      ),
    );
  }
}

class CheckList extends StatelessWidget {
  final Color containercolor;
  final String title;
  final Color iconColor;
  final Color titleColor;
  const CheckList({
    super.key,
    required this.containercolor,
    required this.iconColor,
    required this.title,
    required this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: containercolor,
            border: Border.all(color: Color(0xffB1B1B1)),
          ),
          child: Icon(Icons.check_rounded, size: 20, color: iconColor),
        ),
        SizedBox(width: 11),
        Text(
          title,
          style: TextStyle(
            color: titleColor,
            fontSize: 16,
            fontWeight: FontWeight(400),
          ),
        ),
      ],
    );
  }
}