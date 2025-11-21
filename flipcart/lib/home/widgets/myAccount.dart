import 'package:flipcart/main.dart';
import 'package:flutter/material.dart';
class Myaccount extends StatelessWidget {
  final IconData icon;
  final String tittle;
  
  const Myaccount({super.key,
  required this.icon,
  required this.tittle,
  
  });

  @override
  Widget build(BuildContext context) {
    return Container(
     padding: EdgeInsets.all(14),
     decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10)
     ),
       child: Row(
        children: [
          Icon(icon,size: 28,color: Colors.blue,),
          SizedBox(width: 12,),
          Expanded(child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tittle,style: TextStyle(
                fontSize: 16,fontWeight: FontWeight.w600
              ),)
            ],
          )),
        
          
          Icon(Icons.chevron_right,color: Colors.black54,)
        ],
        
       ),
       
    );
  }
}