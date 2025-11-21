import 'package:flipcart/home/view/Homescreen.dart';
import 'package:flipcart/home/view/pages/account.dart';
import 'package:flipcart/home/view/pages/cart.dart';
import 'package:flipcart/home/view/pages/categories.dart';
import 'package:flipcart/home/view/pages/orders.dart';
import 'package:flipcart/home/widgets/MyOrder.dart';
import 'package:flipcart/home/widgets/bottom_navigation_bar.dart';
import 'package:flipcart/home/widgets/myAccount.dart';
import 'package:flipcart/home/widgets/top_button.dart';
import 'package:flipcart/splashscreen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splashscreen(),
    );
  }
}