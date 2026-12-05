import 'package:flutter/material.dart';
import 'package:grocery_app/Product_type.dart';
import 'package:grocery_app/product_Items.dart';
import 'package:grocery_app/widgets/Search.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 10),
            Text(
              "Find Products",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xff181725),
              ),
            ),
            SizedBox(height: 30),
            Search(hintItem: "search"),
            SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: allPoducts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return ProductType(product: allPoducts[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}