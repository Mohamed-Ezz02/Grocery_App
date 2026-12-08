import 'package:flutter/material.dart';
import 'package:grocery_app/login_screen.dart';
import 'package:grocery_app/widgets/Custom_Click.dart';

class WelcomFirstScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Image.asset("assets/backGround.png").image,
            fit: BoxFit.cover,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,

          children: [
            Image.asset("assets/white_carrot.png"),
            SizedBox(height: 35),
            Text(
              "Welcome\n to our store",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight(600),
                fontStyle: FontStyle.normal,
                color: Color(0xffFFFFFF),
              ),
            ),
            SizedBox(height: 9),
            Text(
              "Ger your groceries in as fast as one hour",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(400),
                color: Color(0xffFFFFFF),
              ),
            ),
            SizedBox(height: 40),
            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginScreen();
                  },
                ),
              ),

              child: CustomClick(
                title: "Get Started",
                color: Color(0xff53B175),
                colorfont: Color(0xffFCFCFC),
              ),
            ),
            SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}