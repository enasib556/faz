import 'package:flutter/material.dart';

import 'category_chip.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          CategoryChip(
            title: 'موصى به',
            isSelected: true,
          ),
          SizedBox(width: 8),
          CategoryChip(title: 'بالقرب منك'),
          SizedBox(width: 8),
          CategoryChip(title: 'رائج'),
          SizedBox(width: 8),
          CategoryChip(title: 'شائع'),
        ],
      ),
    );
  }
}
