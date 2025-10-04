import 'package:flutter/material.dart';
import 'package:flutter_application_6/DetailScreen.dart';
import 'package:flutter_application_6/HomeScreen.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Cofee_Shop",
        theme: ThemeData(scaffoldBackgroundColor: Colors.black87),
        home: HomeScreen());
  }
}
