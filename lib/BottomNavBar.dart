import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          children: [
            Image.asset("lib/assets/home.png", height: 24, width: 24 ,),
            SizedBox(height: 4,),
            Container(
              height: 4,
              width: 20,
              color: Colors.red,
            )
          ],
        ),
        Column(
          children: [
            Image.asset("lib/assets/compass.png", height: 24, width: 24,),
            Container(
              height: 4,
              width: 20,
              color: Colors.transparent,
            )
          ],
        ),
        Container(
          height: 40,
          width: 40,
          decoration: 
          BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(8)
          ),
          child: Icon(
            Icons.add
          ),
        ),
        Column(
          children: [
            Stack(
              children: [
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: Image.asset("lib/assets/archive.png", height: 24, width: 24,),
              ),
              Positioned(
               right: 2,
               top: 1,
                child: Container(
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              )
            ]),
            Container(
              height: 4,
              width: 20,
              color: Colors.transparent,
            )
          ],
        ),
        Column(
          children: [
            Image.asset("lib/assets/folder (3).png", height: 24, width: 24,)
          ],
        ),
      ],
    );
  }
}