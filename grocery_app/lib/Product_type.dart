import 'package:flutter/material.dart';
import 'package:grocery_app/product_Items.dart';
class ProductType extends StatelessWidget {
  final Product_Items product;

  const ProductType({super.key,
  required  this.product
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: product.page==null?null:() => Navigator.push(context, MaterialPageRoute(builder: (context)=>product.page!)),
      child: Container(
        height: 189.11,
        width: 174.5,
        padding: EdgeInsets.symmetric(horizontal: 30,vertical: 20),
        
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: product.color
        ),
        child: Column(children: [Expanded(child: Image.asset(product.image)),
         
         SizedBox(height: 20,),
      
        Text(product.title),
        
        ]),
      ),
    );
  }
}