// YOUR CODE
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurantCommentCard.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';
import '../../main.dart';
class RestaurantCommentsView extends StatelessWidget {
  const RestaurantCommentsView({super.key});

  @override
  Widget build(BuildContext context) {
    // List<Restaurant> result =  allRestaurants;
    return Scaffold(
      floatingActionButton: GestureDetector(
        onTap:() => 
          showModalBottomSheet(
              context: context,
              backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              ),
                builder: (BuildContext context) {
                return RestaurantCommentsForm(); 
              },
          ),
        
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color.fromARGB(255, 108, 218, 255)
          ),
          child: Icon(Icons.add),
        ),
      ),
      appBar: AppBar(),
      body: Column(
        children: [
          // header
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 108, 218, 255),
            ),
            child: Column(
              children: [
                Text('Les crosissant de Ronan'),
                Text('sisowath .phnom penh'),
                // Row(children: [RestaurantTypeChip(), StarsChip(restaurant: ,)]),
              ],
            ),
          ),
          // Expanded(
          //   child: Container(
          //     padding: EdgeInsets.all(10),
          //     child: ListView.builder(
          //     itemCount: result.length
          //     itemBuilder: ,
          //     children: [
          //       Restaurantcommentcard()
          //     ],
          //               ),
          //   ))
          //listview
          // ListView(),
        ],
      ),
    );
  }
}
