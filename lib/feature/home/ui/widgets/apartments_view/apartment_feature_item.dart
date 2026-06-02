import 'package:faz/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ApartmentFeatureItem extends StatelessWidget {
  final String icon;
  final String text;

  const ApartmentFeatureItem({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(text,style: AppTextStyles.font12RegularLightBlackTajawal,),
        SizedBox(width: 4.w),
        SvgPicture.asset(icon, width: 16.w, height: 16.h),
      ],
    );
  }
}