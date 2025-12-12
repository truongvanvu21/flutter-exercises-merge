import 'package:dio/dio.dart';
import 'package:flutter_kt/models/news.dart';
import 'package:flutter_kt/models/product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    var url = 'https://fakestoreapi.com/products';
    var dio = Dio();
    var response =await dio.request(url);
    List<Product> listProduct = [];
    if(response.statusCode == 200 ){
      List list = response.data;
      listProduct = list.map((json) => Product.fromJson(json)).toList();
      print("Lay data thanh cong");
    }
    else {
      print('Loi API');
    }
    return listProduct;
  }

  Future<News> getAllNews() async {
    var url = 'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=8ea32f1e2e164dcc8a783c90b2ef02c2';
    var dio = Dio();
    var response = await dio.get(url);
    if (response.statusCode == 200) {
      print("Lấy dữ liệu thành công");
      return News.fromJson(response.data);
    }

    throw Exception("Không thể tải dữ liệu tin tức");
  }
}

// class NewsAPI {
//   Future<News> getAllNews() async {
//     var url = 'https://newsapi.org/v2/everything?q=tesla&from=2025-11-01&sortBy=publishedAt&apiKey=8ea32f1e2e164dcc8a783c90b2ef02c2';
//     var dio = Dio();
//     var response = await dio.get(url);
//     if (response.statusCode == 200) {
//       print("Lấy dữ liệu thành công");
//       return News.fromJson(response.data);
//     }

//     throw Exception("Không thể tải dữ liệu tin tức");
//   }
// }