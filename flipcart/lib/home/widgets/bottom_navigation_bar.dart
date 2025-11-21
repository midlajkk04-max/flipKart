import 'package:flipcart/home/view/Homescreen.dart';
import 'package:flipcart/home/view/pages/account.dart';
import 'package:flipcart/home/view/pages/cart.dart';
import 'package:flipcart/home/view/pages/categories.dart';
import 'package:flutter/material.dart';

class MyBottomNavigationBar extends StatefulWidget {
  MyBottomNavigationBar({super.key});

  @override
  State<MyBottomNavigationBar> createState() => _MyBottomNavigationBarState();
}

class _MyBottomNavigationBarState extends State<MyBottomNavigationBar> {
  int indexNum = 0;
  List pages = [Homescreen(), Categories(), Account(), Cart()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
            backgroundColor: Color.fromARGB(248, 89, 26, 235),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "categories",
            backgroundColor: Color.fromARGB(248, 89, 26, 235),
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.notifications),
          //   label: "notifications",
          //   backgroundColor: Color.fromARGB(248, 89, 26, 235),
          // ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: "account",
            backgroundColor: Color.fromARGB(248, 89, 26, 235),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "cart",
            backgroundColor: Color.fromARGB(248, 89, 26, 235),
          ),
        ],
        showUnselectedLabels: true,
        currentIndex: indexNum,
        onTap: (int index) {
          setState(() {
            indexNum = index;
          });
        },
      ),
      body: pages.elementAt(indexNum),
    );
  }
}
