import 'package:flutter/material.dart';
import 'package:qwe/sj.dart';

void main() => runApp(AmazonCloneApp());

class AmazonCloneApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Flipkart',
      


      theme: ThemeData(primarySwatch: Colors.orange),
      
      home: AmazonHomePage(),

      debugShowCheckedModeBanner: false,
    );
  }
}

class AmazonHomePage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      'name': 'iPhone 13',
      'image':
      'https://m.media-amazon.com/images/I/71gm8v4uPBL._AC_UL480_FMwebp_QL65_.jpg',
      'price': '₹99,999'
    },




  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flipkart"),
        leading: Icon(Icons.menu),

        actions: [
          IconButton(icon: Icon(Icons.shopping_cart), onPressed: () {}),
        ],
        backgroundColor: Colors.orange.shade700,


      ),



      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(8),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.75),
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  elevation: 2,
                  child: Column(
                    children: [
                      Image.network(product['image']!, height: 120),
                      SizedBox(height: 5),
                      Text(product['name']!,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      Text(product['price']!,
                          style: TextStyle(color: Colors.red)),
                      Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.star,color: Colors.green,),
                              Icon(Icons.star,color: Colors.green,),
                              Icon(Icons.star,color: Colors.green,),
                              Icon(Icons.star,color: Colors.green,),
                              Icon(Icons.star,color: Colors.black,),

                            ],

                          ),

                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Buy Now'),

                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange),

                      ),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
        padding: EdgeInsets.all(8),
        color: Colors.yellow,
        child: TextField(


            decoration: InputDecoration(
              hintText: 'Search Flipkart.in',


              prefixIcon: Icon(Icons.search),



              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),


              fillColor: Colors.white,
              filled: true,

            ),
            ),
        );
    }
}
