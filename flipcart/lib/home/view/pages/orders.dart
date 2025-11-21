import 'package:flipcart/home/widgets/MyOrder.dart';
import 'package:flutter/material.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        title: Text("My Orders"),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.search_rounded),
                          hintText: "Serch your order here"
                        ),
                      ),
                    ),

                    SizedBox(width: 12),

                    Row(
                      children: [
                        Icon(Icons.filter_list, size: 28),
                        SizedBox(width: 6),
                        Text("Filters", style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 18,),
                   Myorder(assetimage: "image/order_1.jpg", title: "Delivered on Dec 26,2022", subtittle: "realme C30 (Denim Black,32GB)"),
                   SizedBox(height: 10,),
                   Myorder(assetimage: "image/order_2.jpg", title: "Delivered on Dec 26,2022", subtittle: "free Discovery + 25% off "),
                    SizedBox(height: 10,),
                    Myorder(assetimage: "image/order_3.jpg", title: "Cancelled on Dec 22,2022", subtittle: "realme C30(Lake Blue,32 GB)"),
                    SizedBox(height: 10,),
                    Myorder(assetimage: "image/order_2.jpg", title: "Cancelled on Dec 22,2022", subtittle: "Discovery + 25% off"),
                    SizedBox(height: 10,),
                    Myorder(assetimage: "image/order_4.jpg", title: "Delivered on Dec 16,2022", subtittle: "OPPO F19 pro+5G(Space,128 GB)"),
                     SizedBox(height: 10,),
                     Myorder(assetimage: "image/order_5.png", title: "Delivered on Dec 16,2022", subtittle: "Discovery + 25% off"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
