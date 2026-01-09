// YOUR CODE
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../../models/restuarant_comment.dart';
import '../../models/comment_repository.dart';

class RestaurantsCommentView extends StatefulWidget {
  const RestaurantsCommentView({super.key, required this.comments});

  final List<Comment> comments;

  @override
  State<RestaurantsCommentView> createState() => _RestaurantsCommentViewState();
}

void onCreate() async {}

class _RestaurantsCommentViewState extends State<RestaurantsCommentView> {
  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No Comment added yet.'));

    if (Comments.isNotEmpty) {
      content = ListView.builder(
        itemCount: Comments.length,
        itemBuilder: (context, index) => CommentTile(comment: Comments[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Miam'),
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
    return Container(
      margin: const EdgeInsets.all(5.0),
      padding: const EdgeInsets.all(20.0),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(comment.comment), Text(comment.rate.toString())],
      ),
    );
  }
}
