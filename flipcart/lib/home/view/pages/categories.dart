import 'package:flipcart/home/widgets/categories.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("All categories"),
        actions: [
          Padding(padding: EdgeInsets.only(right: 15)),
          Icon(Icons.search_rounded)
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(scrollDirection: Axis.horizontal,
           child:  Row(
              children: [
                MyCategories(image: "image/grocery_1.jpg", text: "Top offers",),
                SizedBox(width: 3,),
                 MyCategories(image: "image/grocery_2.jpg", text: "Grocery"),
                 SizedBox(width: 3,),
                 MyCategories(image: "image/grocery_3.jpg", text: "Mobiles"),
                 SizedBox(width: 3,),
                 MyCategories(image: "image/grocery_4.jpg", text: "Fashion"),
                 
                

              ],
            ),
             
            ),
            SizedBox(height: 15,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  MyCategories(image: "image/grocery_5.jpg", text: "Electronics"),
                  SizedBox(width: 3,),
                  MyCategories(image: "image/grocery_6.jpg", text: "Home"),
                  SizedBox(width: 3,),
                  MyCategories(image: "image/grocery_7.jpg", text: "personal care"),
                  SizedBox(width: 3,),
                  MyCategories(image: "image/grocery_8.jpg", text: "Appliances"),
                ],
              ),
            ),
            SizedBox(height: 15,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  MyCategories(image: "image/grocery_9.jpg", text: "Toys & Baby"),
                  SizedBox(width: 3,),
                  MyCategories(image: "image/grocery_10.jpg", text: "Furniyure"),
                  SizedBox(width: 3,),
                  MyCategories(image: "image/grocery_11.jpg", text: "Flights & Hotels"),
                  SizedBox(width: 3,),
                  MyCategories(image: "image/grocery_12.jpg", text: "insurence"),
                ],
              ),
            ),
            SizedBox(height: 15,),
            SingleChildScrollView(scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                MyCategories(image: "image/grocery_13.jpg", text: "Sports"),
                SizedBox(width: 3,),
                MyCategories(image: "image/grocery_14.jpg", text: "Nutritions"),
                SizedBox(width: 3,),
                MyCategories(image: "image/grocery_15.jpg", text: "Bikes"),
                SizedBox(width: 3,),
                MyCategories(image: "image/grocery_16.jpg", text: "Gift cards"),
              ],
            ),
            
            ),
            SizedBox(height: 15,),
            SingleChildScrollView(scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                MyCategories(image: "image/grocery_17.jpg", text: "Medicals"),
                 SizedBox(width: 3,),
                MyCategories(image: "image/grocery_18.png", text: "Home Services"),
                SizedBox(width: 3,),
                MyCategories(image: "image/grocery_19.jpg", text: "Sell -Back"),
              ],
            ),
            
            )
          ],
        ),
        ),
        
      ),),
      
    );
  }
}
