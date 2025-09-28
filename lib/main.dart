import 'package:flutter/material.dart';
import 'package:flutter_course2/home_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
         // fontFamily: 'EpundaSlab',

      ),
     // theme: ThemeData(
     //    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
     //  ),
      home: const LoginPage(title: 'Flutter Demo Home Page'),
    );
  }
}

