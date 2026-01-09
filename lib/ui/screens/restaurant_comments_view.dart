import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../../models/restuarant_comment.dart';
import 'restaurant_comments_form.dart';

class RestaurantsCommentView extends StatefulWidget {
  const RestaurantsCommentView({
    super.key,
    required this.restaurant,
    required this.comments,
  });

  final Restuarant restaurant;
  final List<Comment> comments;

  @override
  State<RestaurantsCommentView> createState() => _RestaurantsCommentViewState();
}

class _RestaurantsCommentViewState extends State<RestaurantsCommentView> {
  late List<Comment> _comments;

  @override
  void initState() {
    super.initState();
    _comments = List.from(widget.comments);
  }

  void onCreate() async {
    Comment? newComment = await Navigator.push<Comment>(
      context,
      MaterialPageRoute(builder: (context) => const RestuarantForm()),
    );
    if (newComment != null) {
      setState(() {
        _comments.add(newComment);
      });
    }
  }

  double get averageRating {
    if (_comments.isEmpty) return 0.0;
    double sum = _comments.fold(0.0, (prev, comment) => prev + comment.rate);
    return sum / _comments.length;
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(
      child: Text(
        'No Comments yet.\nTap + to add one!',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
    );

    if (_comments.isNotEmpty) {
      content = ListView.builder(
        itemCount: _comments.length,
        itemBuilder: (context, index) => CommentTile(comment: _comments[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.restaurant.name),
            Text(
              'Average: ${averageRating.toStringAsFixed(1)} ⭐',
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
        backgroundColor: AppColors.main,
        actions: [IconButton(onPressed: onCreate, icon: const Icon(Icons.add))],
      ),
      body: content,
    );
  }
}

class CommentTile extends StatelessWidget {
  const CommentTile({super.key, required this.comment});

  final Comment comment;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      comment.rate.toString(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(comment.comment, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
