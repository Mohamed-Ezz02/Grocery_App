import 'package:flutter/material.dart';
import 'package:grocery_app/Cart_2.dart';
import 'package:grocery_app/home_screen.dart';
import 'package:grocery_app/widgets/Custom_Click.dart';
import 'package:grocery_app/Custom_cart.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: 6),
          Center(
            child: Text(
              "My Cart",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight(600)),
            ),
          ),
          SizedBox(height: 32),
          Divider(),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return CustomCart(details: allCarts[index]);
                },
                separatorBuilder: (context, index) => Divider(height: 30),
                itemCount: allCarts.length,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              
              showModalBottomSheet(
                context: context,
                builder: (context) => Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Checkout",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight(600),
                                    color: Color(0xff181725),
                                  ),
                                ),
                                Icon(Icons.close),
                              ],
                            ),
                            Divider(height: 40, color: Color(0xffE2E2E2)),
                            CheckoutRow(
                              subtitle: "Select Method",
                              title: "Delivery",
                            ),
                            Divider(height: 40, color: Color(0xffE2E2E2)),
                            Row(
                              children: [
                                Text(
                                  "Payment",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight(600),
                                    color: Color(0xff7C7C7C),
                                  ),
                                ),
                                Spacer(),
                                Image.asset("assets/card.png"),
                                Icon(Icons.arrow_forward_ios),
                              ],
                            ),
                            Divider(height: 40, color: Color(0xffE2E2E2)),
                            CheckoutRow(
                              subtitle: "Pick discount",
                              title: "Promo Code",
                            ),
                            Divider(height: 40, color: Color(0xffE2E2E2)),
                            CheckoutRow(
                              subtitle: "\$13.97",
                              title: "Total Cost",
                            ),
                            Divider(height: 40, color: Color(0xffE2E2E2)),

                            Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight(600),
                                ),
                                children: [
                                  TextSpan(
                                    text:
                                        "By placing an order you agree to our ",
                                    style: TextStyle(color: Color(0xff7C7C7C)),
                                  ),
                                  TextSpan(
                                    text: "Terms ",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  TextSpan(
                                    text: "and ",
                                    style: TextStyle(color: Color(0xff7C7C7C)),
                                  ),
                                  TextSpan(
                                    text: "Condition",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  isScrollControlled: true,
                                  context: context,
                                  builder: (context) {
                                    return Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            58,
                                            151.7,
                                            86,
                                            46,
                                          ),
                                          child: Image.asset(
                                            "assets/circle.png",
                                          ),
                                        ),
                                        //SizedBox(height: 46,),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 74),
                                          child: Text(
                                            "Your Order has been ",
                                            style: TextStyle(
                                              fontSize: 28,
                                              fontWeight: FontWeight(600),
                                            ),
                                          ),
                                          

                                        ),
                                        Text(
                                            "accepted",
                                            style: TextStyle(
                                              fontSize: 28,
                                              fontWeight: FontWeight(600),
                                            ),
                                          ),
                                        SizedBox(height: 20),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 74),
                                          child: Text(
                                            "Your items has been placd and is ",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight(400),
                                            ),
                                          ),
                                        ),
                                        Text(
                                            " on it’s way to being processed",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight(400),
                                            ),
                                          ),
                                         
                                        SizedBox(height: 90,),
                                        InkWell(
                                          onTap: () => Navigator.pop(context),
                                          
                                          
                                          child: CustomClick(title: "Track Order",color: Color(0xff53B175),colorfont: Color(0xffFCFCFC),)),
                                      
                                        InkWell(
                                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen())),
                                          
                                          child: CustomClick(title: "Back to Home",color: Color(0xffFFFFFF),colorfont: Color(0xff181725),)),
                                      ],
                                    );
                                  },
                                );
                              },

                              child: CustomClick(title: "Place Order",color: Color(0xff53B175),colorfont: Color(0xffFCFCFC),),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                isScrollControlled: false,
              );
            },
            child: CustomClick(title: "Go to Checkout",colorfont: Color(0xffFCFCFC),color: Color(0xff53B175),),
          ),
        ],
      ),
    );
  }
}

class CheckoutRow extends StatelessWidget {
  final String subtitle;
  final String title;
  const CheckoutRow({super.key, required this.subtitle, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight(600),
            color: Color(0xff7C7C7C),
          ),
        ),
        Spacer(),

        Text(
          subtitle,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight(600)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),

        Icon(Icons.arrow_forward_ios),
      ],
    );
  }
}