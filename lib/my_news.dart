import 'package:flutter/material.dart';
import 'package:flutter_kt/api.dart';
import 'package:flutter_kt/models/news.dart';
import 'news_detail.dart';

class MyNews extends StatefulWidget {
  const MyNews({super.key});

  @override
  State<MyNews> createState() => _MyNewsState();
}

class _MyNewsState extends State<MyNews> {
  late Future<News> newsData;

  @override
  void initState() {
    super.initState();
    newsData = API().getAllNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tin tức")),
      body: FutureBuilder<News>(
        future: newsData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          }
          if (!snapshot.hasData || snapshot.data!.articles.isEmpty) {
            return const Center(child: Text("Không có dữ liệu"));
          }

          final articles = snapshot.data!.articles;
          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final item = articles[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  leading: item.urlToImage != null
                      ? Image.network(
                          item.urlToImage!,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stack) =>
                              const Icon(Icons.image, size: 50),
                        )
                      : const Icon(Icons.image_not_supported, size: 50),
                  title: Text(item.title,
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  subtitle: Text(item.description,
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => NewsDetail(news: item)),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
