import 'package:flutter/material.dart';
import 'package:grocery_app/Favourite_Items.dart';

class CustomFavourite extends StatelessWidget {
  final FavouriteItems myFavourite;
  const CustomFavourite({super.key, required this.myFavourite});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
     Image.asset(myFavourite.image),
     SizedBox(width: 42,),
     Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(myFavourite.title,style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight(600) 
        ),)
        ,SizedBox(height: 5,),
        Text(myFavourite.subTitle,style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight(400
          )
        ),),
       
      ],
     ),
     Spacer(),
      Text(myFavourite.price,style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight(600),
          color: Color(0xff181725)
        ),),
        Icon(Icons.arrow_forward_ios),
        Divider(height: 35,)

      ],
    );
  }
}