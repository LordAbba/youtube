import 'package:flutter/material.dart';

class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset("lib/assets/youtube (2).png", height: 38, width: 38,),
        SizedBox(width: 6,),
        Text("YouTube", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
        SizedBox(width: 20,),
        SizedBox(
          width: 100,
          height: 50,
          child: TextField(
            decoration: InputDecoration(
              hint: Row(
              children: [
                Text("Search"),
                SizedBox(width: 2,),
                Icon(Icons.search, size: 20,),
              ],),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey)
              )
            ),
          ),
        ),
        SizedBox(width: 100,),
        Stack(
          children: [
            Icon(Icons.notifications),
            Positioned(
              right: 0,
              child: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            )
          ],
        ),
        SizedBox(width: 68,),
        CircleAvatar(
          backgroundImage: AssetImage("lib/assets/profile.jpg"),
        )
      ],
    );
  }
}