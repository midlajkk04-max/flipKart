import 'package:carousel_slider/carousel_slider.dart';
import 'package:flipcart/home/view/pages/account.dart';
import 'package:flipcart/home/view/pages/cart.dart';
import 'package:flipcart/home/view/pages/categories.dart';
import 'package:flipcart/home/widgets/featur_row.dart';
import 'package:flipcart/home/widgets/offer.dart';

import 'package:flipcart/home/widgets/top_button.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {   
 
  
 
  final List<String> productsImages = [
    'image/scrol_2.jpg',
    'image/scrol_3.jpg',
    'image/scrol_4.png',
    'image/scrol_5.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: TopButton(bgColor: Colors.blue, text: 'Flipkart', image: "image/flipcart.jpg", textcolor: Colors.white,)),
                    const SizedBox(width: 20),
                    Expanded(child: TopButton(bgColor: Color.fromARGB(255, 243, 241, 241), text: 'Grocery', image: "image/grocery.jpg", textcolor: Colors.black,)),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    labelText: "Search for products",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                
                CarouselSlider(
                  options: CarouselOptions(
                    height: 180,
                    autoPlay: true,
                    enlargeCenterPage: false,
                    enableInfiniteScroll: true,
                    autoPlayInterval: const Duration(seconds: 2),
                    
                  ),
                  items: productsImages.map((img) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          img,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 10,),
                Row(
                  children: [
                FeaturRow(image: "image/featur_row_1.jpg", text: "superCoin"),
                SizedBox(width: 5,),
                FeaturRow(image: "image/feature_row_2.jpg", text: "coupons"),
                SizedBox(width: 5,),
                FeaturRow(image: "image/feature_row_3.png", text: "plus"),
                SizedBox(width: 5,),
                FeaturRow(image: "image/feature_row_4.png", text: "Credit"),
                SizedBox(width: 5,),
                FeaturRow(image: "image/feature_row_5.jpg", text: "Group buy"),
                  ]
                ),SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                    Offer(image: "image/offer_1.jpg", text: "Laptop Detals", text1: 'from 14,990',),
                  Offer(image: "image/offer_2.webp", text: "Extra 75 off", text1: 'Sale is Live',),
                   Offer(image: "image/offer_3.jpg", text: "Bt calling |1.83", text1: 'sale price 1,499',),
                   
                    ]
                  ),
                ),
                SizedBox(height: 10,),
                Text("Recently Viewed Stores",style: TextStyle(fontWeight: FontWeight.bold),),
              SingleChildScrollView(scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Offer(image: "image/viewed_stores.jpg", text1: "Hony",),
                Offer(image:  "image/image1.jpg", text1: "vegitebles", ),
                Offer(image: "image/viewer_stores_2.jpg", text1: "snacks")
                ],
              ),
              ),
          
              ],
              
            ),
          ),
        ),
        
      ),
     
     
    
      );
       
  
      
    
  }
}
