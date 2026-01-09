import 'package:final_exam/models/restaurantComment.dart';
import 'package:flutter/material.dart';

import 'models/restaurant.dart';
import 'models/restaurant_type.dart';
import 'ui/screens/restaurants_view.dart';
import 'ui/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: AppColors.main,
      debugShowCheckedModeBanner: false,
      home: RestaurantsView(restaurants: allRestaurants,comment: allcomment,),
    );
  }
  List<Comment> get allcomment{
      List<Comment> comment = [
      Comment(
        resId: '3432c',
        star: 2,
        feedback: 'Very good'

      ),
            Comment(
              resId: '3433c',
        star: 4,
        feedback: 'hahah'

      ),      Comment(
        resId: '3434c',
        star: 3,
        feedback: 'Good'

      ),      Comment(
        resId: '3435c',
        star: 2,
        feedback: 'Nice'

      ),      Comment(
        resId: '3436c',
        star: 3,
        feedback: 'Very nice'

      ),
       
    ];
    return comment;

  }


  List<Restaurant> get allRestaurants {
    List<Restaurant> result = [
      Restaurant(
        id: '3432c',
        name: 'Flutter Burger',
        address: 'Street 174, Phnom Penh',
        type: RestaurantType.khmer,
      ),
      
      Restaurant(
        id: '343dcsc',
        name: 'Les croissants de Ronan',
        address: 'Sisowath Quay, Phnom Penh',
        type: RestaurantType.french,

      ),
      
      Restaurant(
        id: '343s2c',
        name: 'La Pizza Del Ronano (the best)',
        address: 'BKK1, Phnom Penh',
        type: RestaurantType.italian,

      ),
      
      Restaurant(
        id: '343sc2c',

        name: 'Final Tacos',
        address: 'Street Exam, Phnom Penh',
        type: RestaurantType.mexican,

      ),
      Restaurant(
                id: '343s2c',
        name: 'No money no Rice',
        address: 'BKK1, Phnom Penh',
        type: RestaurantType.streetfood,

      ),

       Restaurant(
                id: '3ss432c',

        name: 'Ronano the Besto',
        address: 'CADT, Phnom Penh',
        type: RestaurantType.khmer,

      ),
       
    ];
    return result;
  }
}
