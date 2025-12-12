import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: myBody(),
    );
  }
  Widget myBody() {
    return Column(
      children: [
        block1(),
        block2(),
        block3(),
        block4(),
      ],
      
    );
  }
  Widget block1() {
    var src = 
        "https://images.unsplash.com/photo-1519092503391-16a955fda811?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src, height: 350,);
  }

  Widget block2() {
    var title = "Sahara";
    var subtitle = "Miền bắc châu phi";
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text(
                      title,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ), Text(subtitle, style: TextStyle(color: Colors.grey),)],),
                  Row(children: [
                    Icon(Icons.star, color: Colors.red,),
                    Text("41"),
                  ],)
                ]
              ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Facebook", style: TextStyle(fontSize: 16, color: Colors.blueAccent, fontWeight: FontWeight.bold),),
              Icon(Icons.facebook, size: 40, color: Colors.blueAccent,)
            ],
          ),
          Column(
            children: [
              Text("Tiktok", style: TextStyle(fontSize: 16, color: Colors.blueAccent, fontWeight: FontWeight.bold),),
              Icon(Icons.tiktok, size: 40, color: Colors.blueAccent,)
            ],
          ),
          Column(
            children: [
              Text("data data", style: TextStyle(fontSize: 16, color: Colors.blueAccent, fontWeight: FontWeight.bold),),
              Icon(Icons.yard_outlined, size: 40, color: Colors.blueAccent,)
            ],
          )
        ],
      ),
    
    );
  }

  Widget block4() {
    var content = 
        "Sahara là sa mạc lớn nhất trên Trái Đất, là hoang mạc lớn thứ 3 trên Trái Đất, với diện tích hơn 9.000.000 km², xấp xỉ diện tích của Hoa Kỳ và Trung Quốc. Sahara ở phía bắc châu Phi và có tới 2,5 triệu năm tuổi";
    return Padding(padding: const EdgeInsets.all(20.0), child: Text(content),); 
  }
}


