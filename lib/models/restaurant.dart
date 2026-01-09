import 'restaurant_type.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Restuarant {
  final String name;
  final String address;
  final RestaurantType type;
  final String id;

  Restuarant({required this.name, required this.address, required this.type})
    : id = uuid.v4();
}
