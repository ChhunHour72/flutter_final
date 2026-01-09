import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  const RestaurantTypeChip({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 18, 194, 88)
      ),
      child: Text('KHMER')
      );
  }
}