import "dart:convert";

import "package:dio/dio.dart";
import "package:flutter/material.dart";
import 'package:flutter_kt/profile_page.dart';

class LoginProfile extends StatefulWidget {
  const LoginProfile({super.key});

  @override
  State<LoginProfile> createState() => _LoginProfileState();
}

class _LoginProfileState extends State<LoginProfile> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  bool _obscureText = true;
  bool _loading = false;

  Future<void> login() async {
    setState(() => _loading = true);

    var dio = Dio();

    var data = json.encode({
      "username": _userController.text.trim(),
      "password": _passController.text.trim(),
      "expiresInMins": 30,
    });

    try {
      var response = await dio.post(
        'https://dummyjson.com/auth/login',
        data: data,
        options: Options(headers: {"Content-Type": "application/json"}),
      );

      setState(() => _loading = false);

      if (response.statusCode == 200) {
        String token = response.data["accessToken"];

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfilePage(token: token)),
        );
      }
    } catch (e) {
      setState(() => _loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Sai tên đăng nhập hoặc mật khẩu")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Form Login"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            SizedBox(height: 20),
            TextFormField(
              controller: _userController,
              decoration: InputDecoration(
                labelText: "Tên đăng nhập",
                prefixIcon: Icon(Icons.person_sharp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng nhập tên đăng nhập";
                }
                return null;
              },
            ),

            SizedBox(height: 20),

            TextFormField(
              controller: _passController,
              obscureText: _obscureText,
              decoration: InputDecoration(
                labelText: "Mật khẩu",
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng nhập mật khẩu";
                }
              },
            ),

            SizedBox(height: 30),

            SizedBox(
              width: 160,
              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _loading ? null : login,
                child: _loading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text(
                        "ĐĂNG NHẬP",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
