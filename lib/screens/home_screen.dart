import 'package:flutter/material.dart';
import '../data/categories.dart';
import '../data/questions.dart';
import '../models/category.dart';
import '../theme.dart';
import '../widgets/category_card.dart';

class HomeScreen extends StatelessWidget {
  final void Function(Category category) onSelectCategory;

  const HomeScreen({super.key, required this.onSelectCategory});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Would You Rather')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Image.asset('assets/images/logo.png',
                width: 110, height: 110),
          ),
          const SizedBox(height: 14),
          const Center(
            child: Text('Welcome! 👋',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Pick a side in 10 tricky questions and\nsee what everyone else chose.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.grey, height: 1.4),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Choose a category to play',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          // map() builds one card for every category.
          ...categories.map(
            (c) => CategoryCard(
              category: c,
              questionCount: questionsOf(c.id).length,
              onTap: () => onSelectCategory(c),
            ),
          ),
        ],
      ),
    );
  }
}
