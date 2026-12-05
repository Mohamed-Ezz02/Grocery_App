import 'package:flutter/material.dart';
import 'widgets/app_botton.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:const SafeArea(
        child:Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            
            children: [
              SizedBox(height: 20),
              AccountHeader(),
              SizedBox(height: 20),
          
              Divider(),
              AccountItem(
              text: "Orders",
              iconData: Icons.shopping_bag_outlined,
              ),
          
              Divider(),
              AccountItem(
              iconData: Icons.person_outline,
              text: "My Details",
              ),
          
              Divider(),
              AccountItem(
              iconData: Icons.location_on,
              text: "Delivery Address",
              ),
          
              Divider(),
              AccountItem(
              iconData: Icons.payments,
              text: "Payment Methods",
              ),
          
              Divider(),
              AccountItem(
              iconData: Icons.confirmation_number_outlined,
              text: "Promo Cord",
              ),
          
              Divider(),
              AccountItem(
              iconData: Icons.notifications_outlined,
              text: "Notifications",
              ),
          
              Divider(),
              AccountItem(
              iconData: Icons.help_outline,
              text: "Help",
              ),
          
              Divider(),
              AccountItem(
              iconData: Icons.info_outline,
              text: "About",
              ),
              
              SizedBox(height: 20),

              AppBotton(text1: "Log Out",
                          color: Color.fromARGB(255, 221, 222, 221),
                          textColor: Color(0xff53B175),
                          ),
                 
            ],
          ),
        ),
      ),
    );
  }
}

class AccountHeader extends StatelessWidget {
  const AccountHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(27),
                    child: Image.asset("assets/Account.png",
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox (width: 20,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment. start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Expanded(
                                child: Text("Afsar Hossen",
                                 maxLines:1,
                                 overflow: TextOverflow.ellipsis,
                                 style:TextStyle(fontSize: 20),),
                              ),
                            ),
                            SizedBox (width: 10,),
                            Icon(Icons.edit,color:Color (0xff53B175)),
                          ],
                        ),
                        Text("Imshuvo975678@gmail.com",
                        maxLines:1,
                        overflow: TextOverflow.ellipsis,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            );
  }
}


class AccountItem extends StatelessWidget {

  final String text;
  final IconData iconData;
  const AccountItem({super.key, required this. text,required this. iconData});

  @override
  Widget build(BuildContext context) {
    return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 10),
              child: Row(
                children: [
                  Icon(iconData),
                  SizedBox (width: 20,),
                  Expanded (
                    child: Text(text, style: TextStyle(
                      fontSize:18,
                      fontWeight: FontWeight (600),
                      ), maxLines: 1, overflow: TextOverflow.ellipsis,),
                      ), // Expanded
                      Icon(Icons.arrow_forward_ios)
                      ],
                      
                      ),
                      
            );
            
  }
}