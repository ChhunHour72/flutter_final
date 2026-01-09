import 'restaurant_type.dart';
import 'restaurant_Comment.dart';
import 'package:uuid/uuid.dart';

class Restaurant {

  final String id;
  final String name;
  final String address;
  final RestaurantType type;
 
  Restaurant({required this.name, required this.address, required this.type,required this.id});
}
