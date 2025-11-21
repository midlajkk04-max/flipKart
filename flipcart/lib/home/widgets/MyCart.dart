import 'package:flutter/material.dart';

class Mycart extends StatelessWidget {
  final String assetimage;
  final String title;
  final String size;
  final double originalPrize;
  final double offerPrize;
  final String rattingCount;

  const Mycart({
    super.key,
    required this.assetimage,
    required this.title,
    required this.size,
    required this.originalPrize,
    required this.offerPrize,
    required this.rattingCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey[100],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                assetimage,
                height: 120,
                width: 100,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(width: 12),

            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text("Size: $size"),

                  SizedBox(height: 6),

                  
                  Row(
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.green),
                      Icon(Icons.star, size: 16, color: Colors.green),
                      Icon(Icons.star, size: 16, color: Colors.green),
                      Icon(Icons.star_half, size: 16, color: Colors.green),
                      Icon(Icons.star_border, size: 16, color: Colors.green),
                      SizedBox(width: 6),
                      Text("($rattingCount)"),
                    ],
                  ),

                  SizedBox(height: 6),

                  // Prices
                  Row(
                    children: [
                      Text(
                        "₹$originalPrize",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "₹$offerPrize",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "${(((originalPrize - offerPrize) / originalPrize) * 100).round()}% off",
                        style: TextStyle(color: Colors.green),
                      ),
                    ],
                  ),

                  SizedBox(height: 6),

                  Text(
                    "4 offers applied • 2 offers available",
                    style: TextStyle(color: Colors.green, fontSize: 12),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Delivery by Thu Mar 9 | FREE Delivery",
                    style: TextStyle(fontSize: 12),
                  ),

                  SizedBox(height: 12),

                
                  SingleChildScrollView(

                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        TextButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.bookmark_border),
                          label: Text("Save for later"),
                        ),
                        TextButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.delete_outline),
                          label: Text("Remove"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
