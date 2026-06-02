import 'package:faz/core/utils/images_path.dart';
import 'package:faz/feature/home/ui/widgets/hotels_view/recommended_place_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecommendedPlacesList extends StatelessWidget {
  const RecommendedPlacesList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 218.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (_, __) {
          return RecommendedPlaceCard(
            image: IMAGES_PATH.daufltImg3,
            title: 'منتجع الأفق',
            location: 'فري، إندونيسيا',
            price: '480',
            rating: '4.5',
          );
        },
      ),
    );
  }
}