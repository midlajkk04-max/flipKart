import 'package:flipcart/home/view/pages/orders.dart';
import 'package:flutter/material.dart';

class Myaccounting extends StatelessWidget {
  final IconData icon;
  final String tittle;
  final VoidCallback? onTap;

  const Myaccounting({
    super.key,
    required this.icon,
    required this.tittle,
     this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: onTap,     
      borderRadius: BorderRadius.circular(5),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 245, 244, 242),
          borderRadius: BorderRadius.circular(10),
        ),
      
        child: Row(
          children: [
      
      
            Icon(
              icon,
              size: 22,
              color: Colors.black54,
            ),
      
            const SizedBox(width: 15),
      
      
            Text(
              tittle,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
      
            const Spacer(),
      
            
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }
}
