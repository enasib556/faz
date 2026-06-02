import 'package:faz/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../core/utils/images_path.dart';
import 'custim_image_trip.dart';
import 'custom_elvated_button.dart';
import 'custom_row_trip.dart';

class CustomTripItem extends StatelessWidget {
  const CustomTripItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shadowColor: Colors.grey.withOpacity(0.2),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustimImageTrip(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'رحلة المالديف لمدة 5 أيام',
                  style: AppTextStyles.font20RegularDarkBlackTajawal.copyWith(
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'الرحالة للسياحة',
                  style: AppTextStyles.font20RegularDarkBlackTajawal.copyWith(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 16.h),

                Row(
                  children: [
                    CustomRowTrip(
                      icon: IMAGES_PATH.transportIcon,
                      text: 'تشمل التنقلات',
                    ),
                    SizedBox(width: 60.w),
                    CustomRowTrip(
                      icon: IMAGES_PATH.calenderIcon,
                      text: '5 أيام 4 ليالي',
                    ),
                  ],
                ),

                SizedBox(height: 10.h),

                Row(
                  children: [
                    CustomRowTrip(
                      icon: IMAGES_PATH.foodIcon,
                      text: 'الوجبات مشمولة',
                    ),
                    SizedBox(width: 50.w),
                    CustomRowTrip(
                      icon: IMAGES_PATH.hotelIcon,
                      text: 'تشمل الإقامة',
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '\$900',
                          style:
                          AppTextStyles.font20RegularPrimaryColorTajawal,
                        ),
                        Text(
                          'للفرد',
                          style:
                          AppTextStyles.font16RegularLightGreyTajawal
                              .copyWith(fontSize: 12.sp),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      'من 2 إلى 6',
                      style:
                      AppTextStyles.font12RegularLightBlackTajawal,
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.people_outline,
                      color: AppColors.primaryColor,
                      size: 18,
                    ),
                  ],
                ),

                SizedBox(height: 9.h),

                const Divider(
                  indent: 10,
                  endIndent: 10,
                ),

                SizedBox(height: 12.h),

                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    const Text('4.8'),
                    const SizedBox(width: 4),
                    Text(
                      '(120 تقييم)',
                      style:
                      AppTextStyles.font12RegularLightBlackTajawal,
                    ),
                    const Spacer(),
                    CustomElvatedButton(),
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
