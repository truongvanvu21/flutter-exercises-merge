import 'dart:async';
import 'package:flutter/material.dart';


class CountTime extends StatefulWidget {
  const CountTime({super.key});

  @override
  State<CountTime> createState() => _CountTimeState();
}

class _CountTimeState extends State<CountTime> {

  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _remainingSeconds = 0;

  void _startTimer() {
    if (_controller.text.isEmpty) return;

    int? inputSeconds = int.tryParse(_controller.text.trim());
    if (inputSeconds == null) return;

    setState(() {
      _remainingSeconds = inputSeconds;
    });

    _timer?.cancel(); // hủy timer cũ nếu có

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          timer.cancel();
        }
      });
    });
  }

  void _resetTimer() {
    setState(() {
      _timer?.cancel();
      _remainingSeconds = 0;
      _controller.clear();
    });
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.hourglass_bottom),
            SizedBox(width: 10),
            Text("Bộ đếm thời gian"),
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
          Text("Nhập số giây cần đếm", style: TextStyle(fontSize: 18),),
          SizedBox(height: 10),
          SizedBox(
            width: 300,
            height: 60,
            child: TextField(
              controller: _controller,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                // labelText: '',
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            formatTime(_remainingSeconds),
            style: TextStyle(
              fontSize: 43,
              color: const Color.fromARGB(255, 42, 128, 45),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _startTimer,
                child: Text("Bắt đầu"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 134, 125, 124),
                  foregroundColor: Colors.white,
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: _resetTimer,
                child: Text("Đặt lại"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 52, 52, 52),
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
