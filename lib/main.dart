import 'package:flutter/material.dart';
import 'package:prime_capital/index.dart';


void main() {
  runApp(const EngineeringApp());
}

class EngineeringApp extends StatelessWidget {
  const EngineeringApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IndexPage(), 
    );
  }
}
