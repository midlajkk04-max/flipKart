import 'package:flutter/material.dart';
import 'package:flipcart/home/widgets/MyCart.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          title: const Text("My Cart"),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          bottom: const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: "Flipkart (6)"),
              Tab(text: "Grocery"),
            ],
          ),
        ),

        body: TabBarView(
          children: [

          
            ListView(
              children: [

                
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      const Text(
                        "Deliver to: Irfan Habeeb, 673638",
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                      
                       SizedBox(width: 13),

                      Container(
                        height: 18,
                        width: 40,
                        alignment: Alignment.center,
                        color: const Color.fromARGB(255, 238, 241, 242),
                        child: const Text("Home", style: TextStyle(fontSize: 10)),
                      ),

                      const Spacer(),

                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          minimumSize: const Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: const Text("Change", style: TextStyle(fontSize: 10)),
                      ),
                    ],
                    
                  ),
                  
                ),
                
                Text("NADUKKANDI HOUSE,karippur po, Tharayittal,ko..",style: TextStyle(fontSize: 10,color: Colors.grey[500]),),
            
                const Mycart(
                  assetimage: "image/fashion_1.jpg",
                  title: "KETCH FULL sleeve Solid Men jacket",
                  size: "S",
                  originalPrize: 3149,
                  offerPrize: 1200,
                  rattingCount: "5",
                ),

                const Mycart(
                  assetimage: "image/fashion_2.jpg",
                  title: "WALLSTICK 72 cm Life quotes(80/20c...)",
                  size: "pack",
                  originalPrize: 699,
                  offerPrize: 169,
                  rattingCount: "5",
                ),
              ],
            ),

            
            const Center(
              child: Text(
                "Grocery Page",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
