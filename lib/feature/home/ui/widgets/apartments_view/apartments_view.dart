import 'package:flutter/material.dart';
import '../../../../../core/utils/images_path.dart';
import '../../../../../core/widgets/general_property_card.dart';

class ApartmentsView extends StatelessWidget {
  const ApartmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
      ),
      itemCount: 10,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, __) => const GeneralPropertyCard(
        image: IMAGES_PATH.daufltImg2,
        title: 'شقة مطلة على البحر',
        location: 'دبي، الإمارات',
        price: '450',
        type: 'شقة',
        rating: '4.7',
        reviews: '152/8 تقييم',
      ),
    );
  }
}