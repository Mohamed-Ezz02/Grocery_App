import 'package:flutter/material.dart';
import 'package:grocery_app/Container_Data.dart';

class CustomContainer extends StatelessWidget {
  final ContainerData data;
  const CustomContainer({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: data.page==null ?null: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return data.page!;
          },
        ),
      ),
      child: Container(
        padding: EdgeInsets.fromLTRB(15, 20, 14, 15),
        height: 248,
        width: 173,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Color(0xffE2E2E2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(child: Center(child: Image.asset(data.image))),
            SizedBox(height: 20),
            Text(
              data.title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight(600)),
            ),
            SizedBox(height: 5),
            Text(
              data.subTitle,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight(400)),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  data.Price,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
                ),
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: Color(0xff53B175),
                  ),

                  child: Icon(Icons.add, color: Color(0xffffffff)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}