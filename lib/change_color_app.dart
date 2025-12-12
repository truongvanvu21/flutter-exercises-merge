import 'dart:math';

import 'package:flutter/material.dart';

class ChangeColorApp extends StatefulWidget {
  ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

final Color defaultColor = Colors.purple;
final String defaultStringColor = "Tim";

Color bgColor = Colors.purple;
String bgStringColor = "Tim";

List<Color> listColor = [
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.pink,
  Colors.purple,
  Colors.deepOrange,
];
List<String> listColorString = [
  "Do",
  "Xanh la cay",
  "Xanh duong",
  "Hong",
  "Tim",
  "Cam",
];

class _ChangeColorAppState extends State<ChangeColorApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Change Color App"),
        backgroundColor: Colors.yellow,
        centerTitle: true,
      ),
      body: myBody(),
    );
  }

  void _changeColor() {
    var rand = Random();
    var i = rand.nextInt(listColor.length);
    setState(() {
      bgColor = listColor[i];
      bgStringColor = listColorString[i];
    });
  }

  void _resetColor() {
    setState(() {
      bgColor = defaultColor;
      bgStringColor = defaultStringColor;
    });
  }

  Widget myBody() {
    return Container(
      decoration: BoxDecoration(color: bgColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Màu hiện tại là màu:"),
          SizedBox(height: 10,),
          Text(bgStringColor),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _changeColor,
                child: Text("Change color"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: bgColor,
                ),
              ),
              SizedBox(width: 10,),
              ElevatedButton(
                onPressed: _resetColor,
                child: Text("Đặt lại màu"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
