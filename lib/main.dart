import 'package:flutter/material.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'tips_page.dart';

void main() {
  runApp(BeautyApp());
}

class BeautyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beauty App',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        
          
        
      ),
      home: HomePage(),
    );
  }
}

