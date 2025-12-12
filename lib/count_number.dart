import 'package:flutter/material.dart';

class CountNumber extends StatefulWidget {
  CountNumber({super.key});

  @override
  State<CountNumber> createState() => _CountNumberState();
}

class _CountNumberState extends State<CountNumber> {
  final int defaultNumber = 10;

  int curNumber = 10;

  void _decrement() {
    setState(() {
      if (curNumber > 0) --curNumber;
    });
  }

  void _increment() {
    setState(() {
      ++curNumber;
    });
  }

  void _reset() {
    setState(() {
      curNumber = defaultNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.access_time),
            SizedBox(width: 10),
            Text("Number Count App"),
          ],
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Giá trị hiện tại:"),
          Text(
            '$curNumber',
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _decrement,
                child: Row(children: [
                  Icon(Icons.remove),
                  SizedBox(width: 5,),
                  Text("Giảm")
                ],),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: _reset,
                child: Row(children: [
                  Icon(Icons.refresh),
                  SizedBox(width: 5,),
                  Text("Đặt lại")
                ],),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  foregroundColor: Colors.white,
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: _increment,
                child: Row(children: [
                  Icon(Icons.add),
                  SizedBox(width: 5,),
                  Text("Tăng")
                ],),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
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
