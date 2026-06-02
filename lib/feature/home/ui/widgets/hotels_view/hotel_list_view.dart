import 'package:faz/core/widgets/general_property_card.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/images_path.dart';

class HotelListView extends StatelessWidget {
  const HotelListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: 10,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, __) => GeneralPropertyCard(
        image: IMAGES_PATH.daufltImg3,
        title: 'الفيل الذهبي',
        location: 'باريس، فرنسا',
        price: '360',
        type: 'فندق',
        rating: '4.9',
        reviews: '243 تقييم',
      ),
    );
  }
}