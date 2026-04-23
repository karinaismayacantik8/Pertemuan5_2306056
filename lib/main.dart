import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  final String name = "Produk pertama";
  final int price = 1000000;
  final String imageUrl = "https://picsum.photos/id/237/200/300";
  final String description = "warna kulit hita, cakep lucu";

  // widget
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name: name, price: price, imageUrl: imageUrl
          ),
        '/second':(context) => SecondPage(
           name: name, price: price, imageUrl: imageUrl, description: description
        ),
      },
    );
  }
}

      