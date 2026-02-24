import 'package:flutter/material.dart';
import 'package:youtube/TabItems.dart';

class BodyContent extends StatelessWidget {
  const BodyContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TabItems(),
            TabItems(),
            TabItems(),
            TabItems()
          ],
        ),
        
      ],
    );
  }
}