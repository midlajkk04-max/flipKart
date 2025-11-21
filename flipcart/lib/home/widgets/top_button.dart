

import 'package:flutter/material.dart';

class TopButton extends StatelessWidget {
 final Color bgColor;
 final Color textcolor;
 final String text;
 final String image;
 
   TopButton({
    super.key,
    required this.bgColor,
    required this.textcolor,
    required this.text ,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
      decoration: BoxDecoration(
        color: bgColor,
        
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Image.asset(image, width: 25),
          const SizedBox(width: 8),
           Text(
            text,
            style: TextStyle(
              color: textcolor,
              
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],

      ),
    );
  }
}



//  Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
//                         decoration: BoxDecoration(
//                           color: Color.fromARGB(255, 243, 241, 241),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Row(
//                           children: [
//                             Image.asset("image/grocery.jpg", width: 25),
//                             const SizedBox(width: 8),
//                             const Text(
//                               "Grocery",
//                               style: TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),