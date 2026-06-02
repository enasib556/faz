import 'package:faz/feature/home/ui/widgets/hotels_view/recommended_places_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'booking_option_chip.dart';
import 'categories_section.dart';
import 'hotel_list_view.dart';

class HotelsView extends StatelessWidget {
  const HotelsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        SizedBox(height: 16.h),
        CategoriesSection(),
        SizedBox(height: 26.h),
        RecommendedPlacesList(),
        SizedBox(height: 24.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              BookingOptionChip(title: 'حجز اقتصادي'),
              SizedBox(width: 8.w),
              BookingOptionChip(title: 'حجز بالسرير'),
              SizedBox(width: 8.w),
              BookingOptionChip(title: 'حجز كبسولة'),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        HotelListView(),
      ],
    );
  }
}