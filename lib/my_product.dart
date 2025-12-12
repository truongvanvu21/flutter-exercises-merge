import 'package:flutter/material.dart';
import 'package:flutter_kt/api.dart';
import 'package:flutter_kt/models/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  late Future<List<Product>> listProduct;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    var api = API();
    listProduct = api.getAllProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Danh sách sản phẩm"),
        centerTitle: true,
      ),
      body: FutureBuilder(future: listProduct, builder: (context, snap) {
        if(snap.connectionState == ConnectionState.done){
          return myListView(snap.data!);
        }
        else {
          return CircularProgressIndicator();
        }
      }),
    );
  }

  Widget myListView(List<Product> list) {
    // return ListView(
    //   scrollDirection: Axis.vertical,
    //   children: list.map((p) => myItem(p)).toList(),
    // );
    return GridView.builder(
      // padding: ,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: .65,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10
      ), 
      itemCount: list.length,
      itemBuilder: (context, i) {
        return buildItem(list[i]);
      });
  }

  Widget buildItem(Product product) {
    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Image.network(
                product.image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          SizedBox(height: 6),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              "${product.category}",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300
              )
            ),
          ),
          SizedBox(height: 5),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text("\$${product.price}",
              style: TextStyle(
                color: Colors.red,
                fontSize: 18,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          SizedBox(height: 5),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 18,),
                Text("${product.rating.rate} (${product.rating.count})",
                style: TextStyle(fontWeight: FontWeight.w600),)
              ],
            )
          ),
          SizedBox(height: 6),
        ],
      ),
    );
  }
}