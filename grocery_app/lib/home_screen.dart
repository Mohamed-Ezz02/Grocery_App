import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              Image.asset("assets/carrot.png"),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on, color: Color(0xff4C4F4D)),
                  Text(
                    "Dhaka, Banassre",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight(600),
                      color: Color(0xff4C4F4D),
                    ),
                  ), // TextStyle // Text
                ],
              ), // Row

              SizedBox(height: 20),

              TextFormField(
                decoration: InputDecoration(
                  fillColor: Color(0xffF2F3F2),
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15),
                  ), // Outline InputBorder
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15),
                  ), // OutlineInputBorder

                  prefixIcon: Icon(Icons.search),
                  hintText: "Search Store",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight(600),
                    color: Color(0xff7C7C7C),
                  ), // InputDecoration
                ), // TextFormField
              ),

              SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Exclusive Offer",style: TextStyle(
                    fontSize: 24, fontWeight: FontWeight(600)),
                  ), // TextStyle // Text
                  Text("See All",style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(600),
                      color: Color(0xff53B175),
                    ),
                  ), // TextStyle // Tex
                ],
              ),
              SizedBox(height: 20),

              SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context,index){
                    return Container(
                  width: 200,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Color(0xffE2E2E2)), // Border.all
                    borderRadius: BorderRadius.circular(18),
                  ), // BoxDecoration
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(child: Image.asset("assets/apple.png")),
                      SizedBox(height: 12),
                
                      Text(index==0?"ggg":"Red Apple", style: TextStyle(
                        fontSize: 16
                        ),), 
                     SizedBox(height: 5),
                
                      Text("1kg, Priceg",style: TextStyle(
                        color: Color(0xff7C7C7C)
                        ),),
                     SizedBox(height: 20),
                
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("\$4.99", style: TextStyle(
                        fontSize: 18,fontWeight: FontWeight (600)
                        ),), // TextStyle // Text
                
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color (0xff53B175),
                            borderRadius: BorderRadius.circular(17)
                            ), // BoxDecoration
                            child: Icon(Icons.add,color: Colors.white, size: 35,),
                            ) // Container
                             ],
                             )
                    ],
                  ),
                );
                
                  },
                  separatorBuilder: (context,index)=> SizedBox(width: 12,),
                  itemCount: 20,
                
                
                
                
                ),
              )
          

               
            ], // Column
          ),
        ),
      ),
    );
  }
}
    