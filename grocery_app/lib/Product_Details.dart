import 'package:flutter/material.dart';
import 'package:grocery_app/widgets/Custom_Click.dart';

class ProductDetail extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
        children: [
          ColoredBox(color: Color(0xffF2F3F2)),
          Container(
            padding: EdgeInsets.symmetric(vertical: 50, horizontal: 42),
            height: 371,
            width: 413,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
              color: Color(0xffF2F3F2),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_ios)), Icon(Icons.favorite_outline)],
                ),
                Image.asset("assets/Big Apple.png", height: 199, width: 329),
                SizedBox(height: 34),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 15.89,
                      height: 3,
                      decoration: BoxDecoration(
                        color: Color(0xff53B175),
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 3,
                      width: 3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: Color(0xffB3B3B3),
                      ),
                    ),
                    SizedBox(width: 4),
                    Container(
                      height: 3,
                      width: 3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: Color(0xffB3B3B3),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Naturel Red Apple",
                          style: TextStyle(
                            fontWeight: FontWeight(400),
                            fontSize: 24,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "1kg, Price",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight(600),
                            color: Color(0xff7C7C7C),
                          ),
                        ),
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.remove, color: Color(0xffB3B3B3)),
                            SizedBox(width: 20),
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 13,
                                horizontal: 19,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                border: Border.all(color: Color(0xffE2E2E2)),
                              ),
                              child: Text(
                                "1",
                                style: TextStyle(
                                  fontWeight: FontWeight(600),
                                  color: Color(0xff181725),
                                ),
                              ),
                            ),
                            SizedBox(width: 20),

                            Icon(Icons.add, color: Color(0xff53B175)),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.favorite_outline),
                        SizedBox(height: 67.37),
                        Text(
                          "\$4,99",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight(400),
                            color: Color(0xff181725),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Divider(height: 25),
                Text(
                  "Product Detail",

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(600),
                    color: Color(0xff181725),
                  ),
                ),
                SizedBox(height: 9),
                Text(
                  "Apples are nutritious. Apples may be good for weight loss. apples may be good for your heart. As part of a healtful and varied diet.",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight(600),
                    color: Color(0xff7C7C7C),
                  ),
                ),
                Divider(height: 25),
                DetailsRow(image: "assets/container.png", title: "Nutritions"),
                Divider(height: 25),
                DetailsRow(image: "assets/stars.png", title: "Review"),
                SizedBox(height: 20),

               SizedBox(
                width: double.infinity,
                height: 180,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: CustomClick(
                    title: "Add To Basket",
                    color: Color(0xff53B175),
                    colorfont: Color(0xffFCFCFC),
                  ),
                 ),
                ),
               ],
            ),
          ),
        ],
      ),
      )
    );
  }
}

//"Nutritions"  "assets/container.png"
class DetailsRow extends StatelessWidget {
  final String title;
  final String image;

  const DetailsRow({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight(600),
            color: Color(0xff181725),
          ),
        ),
        Spacer(),
        Image.asset(image),
        SizedBox(width: 20),
        Icon(Icons.arrow_forward_ios),
      ],
    );
  }
}