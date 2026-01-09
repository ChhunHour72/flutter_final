import 'package:final_exam/models/restaurantComment.dart';
import 'package:flutter/material.dart';
import '../../../models/restaurant.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key,required this.comment});
  final Comment comment;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      decoration: BoxDecoration(
        
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(10),
      ),

      child: Row(
        children: [
          Icon(Icons.rate_review),
          Text(comment.star.toString(),)
        ],
      )
      );
  }
}