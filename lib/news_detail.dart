import 'package:flutter/material.dart';
import 'package:flutter_kt/models/news.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetail extends StatelessWidget {
  final Article news;
  const NewsDetail({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(news.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            news.urlToImage != null
                ? Image.network(
                    news.urlToImage!,
                    errorBuilder: (c, e, s) =>
                        const Icon(Icons.image, size: 200),
                  )
                : const SizedBox(
                    height: 200,
                    child: Center(child: Icon(Icons.image, size: 80)),
                  ),
            const SizedBox(height: 12),
            Text(
              news.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              news.publishedAt.toString(),
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Text(
              news.content.isNotEmpty ? news.content : news.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            if (news.url.isNotEmpty)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 30, 131, 209), 
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                  final Uri uri = Uri.parse(news.url);

                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Không mở được link")),
                    );
                  }
                },
                child: const Text("Xem bài viết gốc"),
              ),
          ],
        ),
      ),
    );
  }
}
