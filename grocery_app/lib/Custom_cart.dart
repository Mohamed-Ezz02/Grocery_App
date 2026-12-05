import 'package:flutter/material.dart';
import 'package:grocery_app/Cart_2.dart';


class CustomCart extends StatelessWidget {
  final Cart_2 details;
  const CustomCart({super.key,
  required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(details.image),
        Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(details.title,style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight(600)
        ),), 
        SizedBox(height: 5,),
        Text(details.subTitle,style: TextStyle(
          fontSize: 14,
          fontWeight:FontWeight(400)
        ),), 
        SizedBox(height: 13,),
        Row(
          children: [
           Count(icon: Icons.remove,),
           SizedBox(width: 17.5,),
           Text("1",style: TextStyle(
            fontWeight: FontWeight(600),
            fontSize: 16,
            color: Color.fromARGB(255, 37, 23, 23)
           ),),SizedBox(width: 17.5,),

           Count(icon:Icons.add)
          ],
        ),
        
        ]),
        Column(
          children: [
            Icon(Icons.close),
            SizedBox(height: 50,),
            Text(details.price,style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight(600)
            ),),
            
          ],
        )
      ],
    );
  }
}

class Count extends StatelessWidget {
  IconData icon;
 
  Count({super.key,
  required this.icon
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Color(0xffF0F0F0)),
      ),
      child: Icon(icon),
    );
  }
}