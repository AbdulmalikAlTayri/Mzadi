import 'package:flutter/material.dart';
import 'package:mzadi/Screens/homescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المزاد اليمني',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo',
      ),
       // اجعل اتجاه التطبيق من اليمين لليسار
       builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl, 
        child: child!
        ),
        home: const HomeScreen(),

    );
  }
}
