import 'package:faz/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomRowTrip extends StatelessWidget {
  String icon;
  String text;
  CustomRowTrip ({super.key,required this.icon,required this.text});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(icon,width: 16.w,height: 16.h,),
        SizedBox(width: 9.w),
        Text(text,style: AppTextStyles.font12RegularLightBlackTajawal),
      ],
    );
  }
}
