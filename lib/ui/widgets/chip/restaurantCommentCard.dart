import 'package:flutter/material.dart';

class Restaurantcommentcard extends StatelessWidget {
  const Restaurantcommentcard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(57, 158, 158, 158),
        borderRadius: BorderRadius.circular(10)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('hellp'),
          Text('4')
        ],
      ),
    );
  }
}