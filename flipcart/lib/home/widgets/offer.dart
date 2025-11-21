import 'package:flutter/material.dart';

class Offer extends StatelessWidget {
  final String text1;
  final String? text;
  final String image;

  const Offer({
    super.key,
    required this.image,
    required this.text1,
     this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          
          Image(
            image: AssetImage(image),
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),

          
          SizedBox(height: 4),

          
          Text(
            text ?? '',
            style: TextStyle(fontSize: 14),
          ),

          
          Text(
            text1,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
