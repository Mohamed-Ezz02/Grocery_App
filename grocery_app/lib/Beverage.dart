import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/basic.dart';
import 'package:grocery_app/Container_Data.dart';
import 'package:grocery_app/widgets/Custom_container.dart';

class Beverage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 8),

          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_ios)),
                  Text("Beverage",style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight(400)),
                  ),
                  Icon(Icons.tune),
                ],
              ),
              SizedBox(height: 29),

              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),

                  itemBuilder: (context, index) {
                    return CustomContainer(data: allData[index]);
                  },
                  itemCount: allData.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}