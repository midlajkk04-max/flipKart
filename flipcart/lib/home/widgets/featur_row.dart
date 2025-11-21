import 'package:flutter/material.dart';

class FeaturRow extends StatelessWidget {
  final String image;
  final String text;

  const FeaturRow({
    super.key,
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
                  backgroundColor:Color.fromARGB(255, 246, 230, 248),
                  radius: 30,
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage(image),
                  ),
                ),
            
                SizedBox(height: 5),
            
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 12,
                 
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
