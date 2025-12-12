import 'package:flutter/material.dart';

class LocationList extends StatelessWidget {
  const LocationList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Location List"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: mybody(),
        ),
      ),
    );
  }

  Widget mybody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(Icons.notifications_none, color: Colors.black,),
            Icon(Icons.extension, color: Colors.black,)
          ],
        ),
        SizedBox(height: 20),
        RichText(
          textAlign: TextAlign.start,
          text: const TextSpan(
            style: TextStyle(fontSize: 18, color: Colors.black),
            children: [
              TextSpan(text: 'Welcome,\n',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
              TextSpan(text: 'Van Vu',style: TextStyle(fontSize: 28),),
            ],
          ),
        ),
        SizedBox(height: 18),
        TextField(
          decoration: InputDecoration(
            labelText: 'Tìm kiếm',
            prefixIcon: Icon(Icons.search, color: Colors.blue,),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.blue, width: 2),
            ),
          ),
        ),
        SizedBox(height: 30),
        Text("Saved Places", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
        Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
                children: [
                  _buildImageCard('resource/image_2.jpg'),
                  _buildImageCard('resource/image_6.jpg'),
                  _buildImageCard('resource/image_5.jpg'),
                  _buildImageCard('resource/image_3.jpg'),
                ],
              ),
            ),
      ],
    );
  }

  Widget _buildImageCard(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        path,
        fit: BoxFit.cover,
      ),
    );
  }
}