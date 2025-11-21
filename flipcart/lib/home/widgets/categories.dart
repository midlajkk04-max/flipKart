import 'package:flutter/material.dart';
class MyCategories extends StatelessWidget {
  final String image;
  final String text;
  const MyCategories({super.key,
  required this.image,
  required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: Color.fromARGB(255, 246, 230, 248),
                  radius: 39,
                  child: CircleAvatar(
                    
                    radius: 40,
                    backgroundImage: AssetImage(image,),
                  ),

                ),
                Text(text,style: TextStyle(fontWeight: FontWeight.w600),)
                
              ],
            )
          ],
        )
      ],
    );
  }
}