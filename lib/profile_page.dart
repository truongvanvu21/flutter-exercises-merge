import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final String token;
  const ProfilePage({super.key, required this.token});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? user;
  bool loading = true;

  Future<void> loadProfile() async {
    var dio = Dio();

    try {
      var response = await dio.get(
        "https://dummyjson.com/auth/me",
        options: Options(headers: {"Authorization": "Bearer ${widget.token}"}),
      );

      if (response.statusCode == 200) {
        setState(() {
          user = response.data;
          loading = false;
        });
      }
    } catch (e) {
      setState(() => loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Thông tin người dùng")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : user == null
          ? Center(child: Text("Không thể lấy dữ liệu người dùng"))
          : Padding(
              padding: const EdgeInsets.all(10),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// Avatar
                      CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage(user!["image"]),
                      ),
                      SizedBox(height: 10),

                      /// Fullname
                      Text(
                        "${user!["firstName"]} ${user!["lastName"]}",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Username: ${user!["username"]}",
                        style: TextStyle(fontSize: 18),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 2),
                      Text(
                        "Maidenname: ${user!["maidenName"]}",
                        style: TextStyle(fontSize: 18),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 6),

                      Divider(),

                      SizedBox(height: 6),

                      _infoRow("Email", user!["email"]),
                      _infoRow("Gender", user!["gender"]),
                      _infoRow("Birth Date", user!["birthDate"]),
                      _infoRow("Age", "${user!["age"]}"),
                      _infoRow("Phone", user!["phone"]),
                      _infoRow("Height", "${user!["height"]}"),
                      _infoRow("Weight", "${user!["weight"]}"),
                      _infoRow("Blood Group", "${user!["bloodGroup"]}"),
                      _infoRow("IP", "${user!["ip"]}"),
                      _infoRow("University", user!["university"]),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Text(
            "$label:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(width: 10),
          Text(
            value,
            style: TextStyle(fontSize: 18),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
