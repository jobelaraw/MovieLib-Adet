import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(MovieLib());
}

class MovieLib extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}