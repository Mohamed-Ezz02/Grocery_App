
import 'package:flutter/material.dart';

class Product_Items extends StatelessWidget {
  const Product_Items({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
                height: 280,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context,index){
                    return Container(
                  width: 200,
                  
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Color(0xffE2E2E2)), // Border.all
                    borderRadius: BorderRadius.circular(18),
                  ), // BoxDecoration
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(child: Image.asset("assets/Apple.png")),
                      SizedBox(height: 12),
                
                      Text("Red Apple", style: TextStyle(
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
              );
                
  }
}
