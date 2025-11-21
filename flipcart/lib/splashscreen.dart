import 'dart:async';
import 'package:flipcart/home/view/Homescreen.dart';
import 'package:flipcart/home/widgets/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  @override
  void initState() {
    super.initState();
    goHome();
  }

  void goHome() {
    Timer(const Duration(seconds: 5), () {
      if (!mounted) return; 

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  MyBottomNavigationBar()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          "image/flipcart.jpg",
          
          
        ),
      ),
    );
  }
}
