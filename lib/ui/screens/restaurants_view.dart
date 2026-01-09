import 'package:final_exam/models/restuarant_comment.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../../models/retuarant_repositpry.dart';
import 'restaurant_comments_form.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restuarant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

void onClick() async {
  // Comment? newComment = await Navigator.push<Comment>(
  //   context,
  //   MaterialPageRoute(builder: (context) => const RestuarantForm()),
  // );
  // if (newComment != null) {
  //   setState(() {
  //     comments.add(newComment);
  //   });
  // }
}

class _RestaurantsViewState extends State<RestaurantsView> {
  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No Restuanrant added yet.'));

    if (Restaurants.isNotEmpty) {
      content = ListView.builder(
        itemCount: Restaurants.length,
        itemBuilder: (context, index) =>
            RestuarantTile(restuarant: Restaurants[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Miam'),
        actions: [IconButton(onPressed: onClick, icon: const Icon(Icons.add))],
      ),
      body: content,
    );
  }
}

class RestuarantTile extends StatelessWidget {
  const RestuarantTile({super.key, required this.restuarant});

  final Restuarant restuarant;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(5.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.secondary,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(restuarant.name),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Chip(avatar: Icon(Icons.star, size: 18), label: Text('0.0')),
              const SizedBox(width: 10),
              Chip(
                label: Text(restuarant.type.name),
                backgroundColor: restuarant.type.color,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
