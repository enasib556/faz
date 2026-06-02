import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../feature/home/ui/widgets/apartments_view/apartment_feature_item.dart';
import '../utils/app_text_styles.dart';
import '../utils/images_path.dart';

class GeneralPropertyCard extends StatelessWidget {
  final String image;
  final String title;
  final String location;
  final String price;
  final String type;
  final String rating;
  final String reviews;
  const GeneralPropertyCard({super.key, required this.image, required this.title, required this.location, required this.price, required this.type, required this.rating, required this.reviews});

  @override
  Widget build(BuildContext context) {
    return  Card(
      elevation: 10,
      shadowColor: Colors.grey.withOpacity(0.3),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    image,
                    width: 80.w,
                    height: 90.h,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                          width: 100.w,
                          child: Text(title, style: AppTextStyles.font16RegularDarkBlackTajawal)),
                      SizedBox(height: 4.h),
                      Text(location, style: AppTextStyles.font12RegularLightGreyTajawal),
                      SizedBox(height: 3.h),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 18.sp,),
                          SizedBox(width: 4.w),
                          Text(rating,style: AppTextStyles.font16RegularDarkBlackTajawal.copyWith(fontSize: 12.sp),),
                          SizedBox(width: 4.w),
                          Text(reviews, style: AppTextStyles.font12RegularLightBlackTajawal,),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text('\$$price', style: AppTextStyles.font20RegularPrimaryColorTajawal.copyWith(fontSize: 24.sp)),
                    SizedBox(height: 8.h),
                    Text(
                        'في الليلة',
                        style: AppTextStyles.font12RegularLightGreyTajawal),
                    SizedBox(height: 8.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(type,style: AppTextStyles.font12RegularLightBlackTajawal),
                        SizedBox(width: 4.w),
                        SvgPicture.asset(IMAGES_PATH.departmentIcon, width: 16.w, height: 16.h),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 12.h),
            Divider(indent: 5,endIndent: 5,),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                ApartmentFeatureItem(
                  icon: IMAGES_PATH.washingIcon,
                  text: 'غسيل',
                ),
                ApartmentFeatureItem(
                  icon: IMAGES_PATH.wifiIcon,
                  text: 'Wi-Fi',
                ),
                ApartmentFeatureItem(
                  icon: IMAGES_PATH.kitchenIcon,
                  text: 'مطبخ',
                ),
                ApartmentFeatureItem(
                  icon: IMAGES_PATH.bedIcon,
                  text: '2 غرف',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
