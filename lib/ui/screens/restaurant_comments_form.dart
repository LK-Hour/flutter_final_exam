import 'package:flutter/material.dart';

import '../../models/restuarant_comment.dart';
import '../theme.dart';

class RestuarantForm extends StatefulWidget {
  const RestuarantForm({super.key});

  @override
  State<RestuarantForm> createState() {
    return _RestuarantFormState();
  }
}

class _RestuarantFormState extends State<RestuarantForm> {
  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Default settings
  static const defaultComment = '';

  // Inputs
  final _rateController = TextEditingController();
  final _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize inputs with default settings
    _commentController.text = defaultComment;
  }

  @override
  void dispose() {
    // Dispose the controllers
    _rateController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void onReset() {
    _formKey.currentState!.reset();
    _rateController.clear();
    _commentController.clear();
  }

  void onAdd() {
    if (_formKey.currentState!.validate()) {
      // Create and return the new comment
      Comment newComment = Comment(
        rate: int.parse(_rateController.text),
        comment: _commentController.text,
      );

      Navigator.pop<Comment>(context, newComment);
    }
  }

  String? validateComment(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a comment";
    }

    if (value.length < 10) {
      return "Comment must be at least 10 characters";
    }

    if (value.length > 200) {
      return "Comment must be less than 200 characters";
    }

    return null; //valid
  }

  String? validateRate(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a rating";
    }

    final rate = int.tryParse(value);
    if (rate == null) {
      return "Please enter a valid number";
    }

    if (rate < 1 || rate > 5) {
      return "Rating must be between 1 and 5";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add a Comment'),
        backgroundColor: AppColors.main,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                validator: validateRate,
                controller: _rateController,
                keyboardType: TextInputType.number,
                maxLength: 1,
                decoration: const InputDecoration(
                  label: Text('Rating (1-5)'),
                  hintText: 'Enter a rating from 1 to 5',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.star),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                validator: validateComment,
                controller: _commentController,
                maxLines: 5,
                maxLength: 200,
                decoration: const InputDecoration(
                  label: Text('Comment'),
                  hintText: 'Write your comment here...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onReset,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onAdd,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.main,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Add Comment'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
