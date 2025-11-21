import 'package:flipcart/home/view/pages/orders.dart';
import 'package:flutter/material.dart';
import 'package:flipcart/home/widgets/accoun.dart';
import 'package:flipcart/home/widgets/myAccount.dart';

class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                
                Text(
                  "Hey! Irfan HABEEB",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Row(
                  children: [
                   Text(
                    "Explore",
                    style: TextStyle(color: Colors.grey),),
                    SizedBox(width: 3,),
                    Text("Flipkart",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue),),
                    SizedBox(width: 3,),
                    Text("plus >",style: TextStyle(color: Colors.amberAccent),)
                  ],
                ),

                
                SizedBox(height: 6),

                
                Row(
                  children: [
                    Expanded(
                      child: Myaccounting(
                        icon: Icons.inventory_2_outlined,
                        tittle: "Orders",
                         onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Orders()));
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Myaccounting(
                        icon: Icons.favorite_border,
                        tittle: "Wishlist",
                       
                      ),

                    ),
                  ],
                ),
                Column(
                  children: [
                    Row(
                      children: [
                          Expanded(
                      child: Myaccounting(
                        icon: Icons.card_giftcard,
                        tittle: "Coupons",
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Myaccounting(
                        icon: Icons.headset_mic,
                        tittle: "Helpcenter",
                      ),
                    )
                      ]
                    )
                  ],
                ),

                SizedBox(height: 20),

                Divider(thickness: 10,color:  Color.fromARGB(255, 240, 238, 238),),
                Text("Credit Options",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 8),
                Myaccount(icon: Icons.calendar_today, tittle: "Flipkart Pay Later"),
                Myaccount(
                    icon: Icons.credit_card,
                    tittle: "Flipkart Axis Bank Credit Card"),

                SizedBox(height: 18),
                Divider(thickness: 10,color:  Color.fromARGB(255, 240, 238, 238),),
                SizedBox(height: 10,),
                Image.asset("image/level_up.jpg",
                    width: double.infinity, height: 120, fit: BoxFit.cover),

                SizedBox(height: 20),

              
                Text("Account Settings",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Myaccount(icon: Icons.stream, tittle: "Flipkart Plus"),
                Myaccount(icon: Icons.person, tittle: "Edit Profile"),
                Divider(thickness: 10,color:  Color.fromARGB(255, 240, 238, 238),),
                SizedBox(height: 20),

            
                Text("Settings",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Myaccount(icon: Icons.language, tittle: "Select Language"),
                Myaccount(
                    icon: Icons.notifications_none,
                    tittle: "Notification Settings"),
                Divider(thickness: 10,color:  Color.fromARGB(255, 240, 238, 238),),
                SizedBox(height: 20),

              
                Text("My Activity",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Myaccount(icon: Icons.rate_review, tittle: "Reviews"),
                Myaccount(
                    icon: Icons.question_answer, tittle: "Questions & Answers"),
               Divider(thickness: 10,color:  Color.fromARGB(255, 240, 238, 238),),
                SizedBox(height: 20),

                
                Text("Earn With Flipkart",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Myaccount(icon: Icons.star, tittle: "Creator Studio"),
                Myaccount(
                    icon: Icons.storefront_outlined, tittle: "Sell on Flipkart"),
                Divider(thickness: 10,color:  Color.fromARGB(255, 240, 238, 238),),
                SizedBox(height: 20),

                
                Text("Feedback & Information",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Myaccount(icon: Icons.description_outlined,
                    tittle: "Terms, Policies & Licenses"),
                Myaccount(
                    icon: Icons.help_outline, tittle: "Browse FAQs"),
               Divider(thickness: 10,color:  Color.fromARGB(255, 240, 238, 238),),
                SizedBox(height: 20),

                Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text("Log Out"),
                    ),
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
