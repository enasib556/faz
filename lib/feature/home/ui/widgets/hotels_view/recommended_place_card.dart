import 'package:faz/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecommendedPlaceCard extends StatelessWidget {
  const RecommendedPlaceCard({
    super.key,
    required this.image,
    required this.title,
    required this.location,
    required this.price,
    required this.rating,
    this.isFavorite = false,
  });

  final String image;
  final String title;
  final String location;
  final String price;
  final String rating;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 156.w,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              height: 240.h,
              width: double.infinity,
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.black,
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            right: 16,
            left: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,style: AppTextStyles.font14RegularWhiteTajawal),
                SizedBox(height: 4.h),
                Text(location,style: AppTextStyles.font12RegularLightWhiteTajawal),
                SizedBox(height: 7.h),
                Row(
                  children: [
                    Text('$price ريال/ليلة',style: AppTextStyles.font14RegularWhiteTajawal.copyWith(fontSize: 12.sp)),
                    const Spacer(),
                    Text(rating,style: AppTextStyles.font14RegularWhiteTajawal.copyWith(fontSize: 12.sp)),
                    SizedBox(width: 4.w),
                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}