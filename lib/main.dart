import 'package:flutter/material.dart';
import 'package:mungry_app/splash_view.dart';

void main() {
  runApp( HUNGRYAppp());
}

class HUNGRYAppp extends StatelessWidget {
  const HUNGRYAppp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: SplashView(),);}}

