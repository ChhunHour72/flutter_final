import 'package:final_exam/models/restaurantComment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/chip/restaurantCard.dart';
class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants,required this.comment});

  final List<Restaurant> restaurants;
  final List<Comment> comment;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  
  bool isChecked = false;

  void goDetail(){
      Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                  RestaurantCommentsView()

                ),
              );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
                        Row(
              children: [
                              Checkbox(value: isChecked, onChanged: (bool? newValue){
              setState(() {
                isChecked = newValue!;
              });
            }),
            Text('show only khmer')
              ]


            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.restaurants.length,
                itemBuilder: (context,index)=>Restaurantcard(onTap: goDetail,restaurant:widget.restaurants[index],comment: widget.comment[index],)
              ),
            )
          ],
        )
      ),      // YOUR CODE
    );
  }
}
 

