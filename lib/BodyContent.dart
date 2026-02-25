import 'package:flutter/material.dart';
import 'package:youtube/TabItems.dart';

class BodyContent extends StatelessWidget {
  const BodyContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TabItems(),
                TabItems(),
                TabItems(),
                TabItems()
              ],
            ),
          ),
          Column(
            children: [
              Stack(
                children: [
                  Container(
                height: 200,
                width: double.infinity,
                color: Colors.red,
                child: Center(child: Text("Video Player", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)),
              ),
              Positioned(child: Container(
                height: 30,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.black.withOpacity(0.7)
                ),
                child: Center(child: Text("12:34", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),)),
              ), bottom: 10, right: 10,),
                
                Positioned(
                  top: 1, left: 1,
                  child: Container(
                height: 30,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7)
                ),
                child: Center(child: Text("LIVE", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),)),
                ))
              ],
              ),
                Padding(
                padding: const EdgeInsets.all(6.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.red,
                      child: Text("M", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),),
                    ),
                    SizedBox(width: 10,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Flutter YouTube Recreation", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                        Row(
                          children: [
                            Image.asset("lib/assets/circle.png", height: 15, width: 15,),
                            SizedBox(width: 5,),
                            Text("1.2M views - 1 day ago", style: TextStyle(fontSize: 14, color: Colors.grey),),
                          ],
                        )
                      ],
                    ),
                    Spacer(),
                    Image.asset("lib/assets/dots.png", height: 20, width: 20,)
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}