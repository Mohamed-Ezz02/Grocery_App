import 'package:flutter/material.dart';
import 'package:grocery_app/screen2.dart';
import 'widgets/app_botton.dart';
import 'package:grocery_app/bottom_nav_bar_screen.dart';


class LoginScreen extends StatelessWidget {
const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 22),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.start,
              children: [
            
              SizedBox(
                height: 28.42,
                ),
                Center(child: Image.asset("assets/carrot.png")),
                SizedBox(height: 100.21,),
                
                
                Text("Login", style:TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600
              ), ), // TextStyle // Text
            
              SizedBox(height:15,),
            
            
              Text("Enter your emails and password",
              style: TextStyle(
                fontSize: 16,
                color: Color(0xff7C7C7C)
                ), // TextStyle
              ), // 
            
              SizedBox(height: 40,),
              TextFormField(
                cursorColor: Color(0xff53B175),
                decoration:InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xffE2E2E2)
                    )
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xff53B175)
                    )
                  ),
            
                  label: Text("Email"),
                  labelStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.grey
                  ),
                ), 
                ), // InputDecoration
                
                SizedBox(height: 30,),

            
                TextFormField(
                  decoration:InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xffE2E2E2)
                    )
                  ),
                   focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xff53B175)
                    )
                  ),
                  label: Text("Password"),
                  labelStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.grey
            
                  ),
                  suffixIcon: Icon(Icons.visibility_off,color: Colors.grey,)
            
                )
                ),
                
                 SizedBox(height: 20,),
                 

                 Align(
                  alignment:Alignment.centerRight,
                  child: Text("Forgot Password?")),
                 SizedBox(height: 30,),
                 GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BottomNavBarScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 24.5),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xff53B175),
                        borderRadius: BorderRadius.circular(19),
                        ),
                        child: Center(
                          child: Text("Login",style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        ),
                       ),
                      ),
                     ),
                    ), 
                 
            
                  SizedBox(height: 25,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account?",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      )
                      ),
                        GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Screen2(),
                          ),
                        );
                      },
                      
                      child: Text("Sign Up", style: TextStyle(
                          color: Color(0xff52B175)
                        ),),
                        ),
                    ],
                  )
                  ],
             ),
          ),
     ),
),
    );
  }
}
