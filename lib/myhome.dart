import 'package:flutter/material.dart';
import 'package:flutter_kt/count_number.dart';
import 'package:flutter_kt/count_time.dart';
import 'package:flutter_kt/formlogin.dart';
import 'package:flutter_kt/formregister.dart';
import 'package:flutter_kt/location_list.dart';
import 'package:flutter_kt/location_list_2.dart';
import 'package:flutter_kt/login_profile.dart';
import 'package:flutter_kt/my_news.dart';
import 'package:flutter_kt/my_product.dart';
import 'package:flutter_kt/myhomepage.dart';
import 'package:flutter_kt/my_classroom.dart';
import 'package:flutter_kt/change_color_app.dart';

class Myhome extends StatelessWidget {
  const Myhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Trương Văn Vũ - 22T1020528")),
      body: Center(
        child: Builder(
          builder: (context) => ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 30, 131, 209),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            child: Text("Mở Drawer"),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: const Color.fromARGB(255, 89, 161, 220)),
              child: Column(
                children: [
                  Text(
                    "Trương Văn Vũ",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                  Text(
                    "22T1020528",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ],
              ),
            ),
            // Bài 1
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 1"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyHomePage()),
                );
              },
            ),

            // Bài 2
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 2"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyClassroom()),
                );
              },
            ),

            // Bài 3
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 3"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LocationList()),
                );
              },
            ),

            // Bài 4
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 4"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LocationList_2()),
                );
              },
            ),

            // Bài 5
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 5"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChangeColorApp()),
                );
              },
            ),

            // Bài 6
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 6"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CountNumber()),
                );
              },
            ),

            // Bài 7
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 7"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CountTime()),
                );
              },
            ),

            // Bài 8
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 8"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Formlogin()),
                );
              },
            ),

            // Bài 9
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 9"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FormRegister()),
                );
              },
            ),

            // Bài 10
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 10"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyProduct()),
                );
              },
            ),

            // Bài 11
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 11"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyNews()),
                );
              },
            ),

            // Bài 12
            ListTile(
              leading: Icon(Icons.book),
              title: Text("Bài 12"),
              onTap: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginProfile()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Trang chủ")),
      body: Center(child: Text("Đây là trang chủ")),
    );
  }
}

class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tài khoản")),
      body: Center(child: Text("Đây là trang tài khoản")),
    );
  }
}
