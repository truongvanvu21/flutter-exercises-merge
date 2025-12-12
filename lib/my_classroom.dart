import 'package:flutter/material.dart';

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Classroom List"),
      ),
      body: SafeArea(child: myBody()),
    );
  }

  Widget myBody() {
    return  ListView(
        scrollDirection: Axis.vertical,
        children: List.generate(10, (index) => box1()),
    );
  }

  Widget box1() {
    return Container(
      height: 120,
      margin: EdgeInsets.only(top: 0, left: 20, right: 20, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        // border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
        color: Colors.amberAccent
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("XML và ứng dụng - Nhóm 1", style: TextStyle(fontSize: 22),),
                  Text("2025-2026.Tin458.001", style: TextStyle(fontSize: 16),)
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text("58 học viên", style: TextStyle(color: Colors.red, fontSize: 15),),
              )
            ],
          ),
          // IconButton(onPressed: (){print("Add button pressed");}, icon: Icon(Icons.more_horiz), iconSize: 40,)
          InkWell(onTap: () => "Bạn đã bấm",child: Icon(Icons.more_horiz, size: 40,))
          // PopupMenuButton(
          //   icon: Icon(Icons.more_horiz),
          //   onSelected: (value) {
          //     if(value == 'edit'){
          //       print('Chỉnh sửa được chọn');
          //     }
          //     else if(value == 'delete'){
          //       print('Xóa được chọn');
          //     }
          //   },
          //   itemBuilder: (BuildContext context) => [
          //     PopupMenuItem(
          //       value: 'edit',
          //       child: Row(
          //         children: [
          //           Icon(Icons.edit, color: Colors.blueAccent,),
          //           SizedBox(width: 6,),
          //           Text('Chỉnh sửa'),
          //         ],
          //       ), 
          //     ),
          //     PopupMenuItem(
          //       value: 'delete',
          //       child: Row(
          //         children: [
          //           Icon(Icons.delete, color: Colors.red,),
          //           SizedBox(width: 6,),
          //           Text('Xóa'),
          //         ],
          //       ), 
          //     )
          //   ],
          // )
        ],
      ),
    );
  }
}