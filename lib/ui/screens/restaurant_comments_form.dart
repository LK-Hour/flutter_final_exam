// YOUR CODEimport 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../models/restuarant_comment.dart';

Uuid uuid = const Uuid();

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
  static const defaultRate = "New Comment";
  static const defaultComment = '';

  // Inputs
  final _rateController = TextEditingController();
  final _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Initialize intputs with default settings
    _rateController.text = defaultRate;
    _commentController.text = defaultComment;
  }

  @override
  void dispose() {
    super.dispose();

    // Dispose the controlers
    _rateController.dispose();
    _commentController.dispose();
  }

  void onReset() {
    // Will be implemented later - Reset all fields to the initial values

    _formKey.currentState!.reset();
  }

  void onAdd() {
    if (_formKey.currentState!.validate()) {
      // Create and return the new grocery
      Comment newComment = Comment(
        rate: int.parse(_rateController.text),
        comment: _commentController.text,
      );

      Navigator.pop<Comment>(context, newComment);
    }
  }

  String? validateComment(String? value) {
    if (value == null || value.isEmpty || value == defaultRate) {
      return "Enter a comment";
    }

    if (value.length < 10 || value.length > 50) {
      return "Enter a text btw 10 to 50 characters";
    }

    return null; //valid
  }

  String? validateRate(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter a Rate";
    }

    if (int.tryParse(value) == null || int.parse(value) <= 0) {
      return "Enter a valid number greater than zero";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a new item')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                validator: validateRate,
                controller: _rateController,
                maxLength: 50,
                decoration: const InputDecoration(label: Text('Rate')),
              ),
              const SizedBox(height: 10),
              TextFormField(
                validator: validateComment,
                controller: _rateController,
                decoration: const InputDecoration(label: Text('Rate')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
