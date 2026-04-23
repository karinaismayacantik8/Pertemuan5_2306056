import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  final String name;
  final int price;
  final String imageUrl;

  // const
  const HomePage({
    required this.name,
    required this.price,
    required this.imageUrl,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Image.network(imageUrl),
          Text(name, style: TextStyle(fontWeight: .bold,fontSize: 24)),
          Text(price.toString(), style: TextStyle(fontSize: 20, color:Colors.green)
          ),
          ElevatedButton(
            child: Text(
              'Lihat Detail',
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          )
        ],
        ),
      );
  }
}