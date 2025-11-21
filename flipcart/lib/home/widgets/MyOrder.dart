import 'package:flutter/material.dart';

class Myorder extends StatefulWidget {
  final String assetimage;
  final String title;
  final String subtittle;

  const Myorder({
    super.key,
    required this.assetimage,
    required this.title,
    required this.subtittle,
  });

  @override
  State<Myorder> createState() => _MyorderState();
}

class _MyorderState extends State<Myorder> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              widget.assetimage,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: 10),

          
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              
                
                 Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              

              SizedBox(height: 10),

              
              Text(
                widget.subtittle,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 13,
                ),
              ),
            ],
          ),

          Spacer(),

          
          Icon(
            Icons.arrow_forward_ios,
            size: 18,
          ),
        ],
      ),
    );
  }
}
