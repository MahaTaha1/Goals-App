import 'package:flutter/material.dart';
import 'package:goals_notes/color/my_color.dart';

class NoGoals extends StatelessWidget {
  const NoGoals({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "NO Goals",
        style: TextStyle(fontSize: 30, color: MyColor.mainColor),
      ),
    );
  }
}
