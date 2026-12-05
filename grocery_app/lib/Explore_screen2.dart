import 'package:flutter/material.dart';
import 'package:grocery_app/Container_Data.dart';
import 'package:grocery_app/Filter_screen.dart';
import 'package:grocery_app/widgets/Custom_container.dart';
import 'package:grocery_app/widgets/Search.dart';


class ExploreScreen2 extends StatelessWidget {
  const ExploreScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 23),
        child: SafeArea(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: Search(hintItem: "Egg")),
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FilterScreen()),
                    ),
                    child: Icon(Icons.tune),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
          
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount:allData.length,
                  itemBuilder: (context, index) {
                    return CustomContainer (data: Exploredata [index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}