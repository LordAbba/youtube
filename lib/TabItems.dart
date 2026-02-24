import 'package:flutter/material.dart';

class TabItems extends StatelessWidget {
  const TabItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35,
      width: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.transparent,
        border: Border.all(
          width: 2,
          color: Colors.red,
        )
      ),
      child: Center(
        child: Text("All", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),),
      ),
    );
  }
}