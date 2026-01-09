import 'package:final_exam/models/restuarant_comment.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../../models/retuarant_repositpry.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restuarant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  void onRestaurantTap(Restuarant restaurant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            RestaurantsCommentView(restaurant: restaurant, comments: []),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No Restaurant added yet.'));

    if (widget.restaurants.isNotEmpty) {
      content = ListView.builder(
        itemCount: widget.restaurants.length,
        itemBuilder: (context, index) => RestuarantTile(
          restuarant: widget.restaurants[index],
          onTap: () => onRestaurantTap(widget.restaurants[index]),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Miam'),
        backgroundColor: AppColors.main,
      ),
      body: content,
    );
  }
}

class RestuarantTile extends StatelessWidget {
  const RestuarantTile({
    super.key,
    required this.restuarant,
    required this.onTap,
  });

  final Restuarant restuarant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColors.secondary,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              restuarant.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              restuarant.address,
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Chip(
                  avatar: const Icon(Icons.star, size: 18, color: Colors.amber),
                  label: const Text('0.0'),
                  backgroundColor: Colors.grey[200],
                ),
                const SizedBox(width: 10),
                Chip(
                  label: Text(
                    restuarant.type.name.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: restuarant.type.color,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
