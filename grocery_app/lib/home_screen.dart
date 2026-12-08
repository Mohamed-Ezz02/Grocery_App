import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:grocery_app/Container_Data.dart';
import 'package:grocery_app/widgets/Custom_container.dart';
import 'package:grocery_app/widgets/CustomRow.dart';
import 'package:grocery_app/widgets/Search.dart';
import 'package:grocery_app/second_ListView.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 65.31, horizontal: 24.71),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset("assets/carrot.png", height: 23.78, width: 20.88),

                SizedBox(height: 9.71),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on),
                    SizedBox(width: 4.53),
                    Text(
                      "Dhaka, Banassre",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight(600),
                        color: Color(0xff4C4F4D),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 22.57),

                Search(hintItem: "search"),
                SizedBox(height: 20,),

                HomeSlider(),

                SizedBox(height: 30),
                CustomRow(text: "Exclusive Offer"),
                SizedBox(height: 20),

                SizedBox(
                  height: 240,
                  child: ListView.separated(
                    itemCount: 2,
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 10);
                    },
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return CustomContainer(data: Exclusive_Offer[index]);
                    },
                  ),
                ),
                SizedBox(height: 30),
                CustomRow(text: "Best Selling"),
                SizedBox(height: 20),

                SizedBox(
                  height: 240,
                  child: ListView.separated(
                    itemCount: 2,
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 10);
                    },
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return CustomContainer(data: Best_Selling[index]);
                    },
                  ),
                ),
                SizedBox(height: 30),
                CustomRow(text: "Groceries"),
                SizedBox(height: 20),

                ListView2(
                  image: ["assets/pulses.png", "assets/Rice.png"],
                  text: ["Pulses", "Rice"],
                  color: [
                    Color.fromARGB(255, 239, 196, 150),
                    Color.fromARGB(255, 170, 241, 196),
                  ],
                ),
                SizedBox(height: 20),

                SizedBox(
                  height: 240,
                  child: ListView.separated(
                    itemCount: 2,
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 10);
                    },
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return CustomContainer(data: Groceries[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

List<String> images = [
    "assets/banner.png",
      "assets/banner2.png",
       "assets/banner3.png",
];

class HomeSlider extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider (
      options: CarouselOptions(
        height: 150.0,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 1.0,
      ),

      items: images.map((i) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 5.0),
              decoration:BoxDecoration(image: DecorationImage(image: Image.asset(i).image,fit: BoxFit.fill),),
             // child: Image.asset(i),
              
            );
          },
        );
      }).toList(),
    );
  }
}