import 'package:flutter/material.dart';

class BookingOptionChip extends StatelessWidget {
  const BookingOptionChip({
    super.key,
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 7.0),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xffE6E6E6),
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bed_outlined),
            const SizedBox(width: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}