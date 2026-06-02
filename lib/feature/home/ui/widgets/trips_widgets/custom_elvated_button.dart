import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_font_weight_helper.dart';

class CustomElvatedButton extends StatelessWidget {
  const CustomElvatedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 168.w,
      height: 48.h,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          'عرض البرنامج بالكامل',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Tajawal',
            fontSize: 13.5.sp,
            fontWeight: AppFontWeightHelper.extraBold,
          ),
        ),
      ),
    );
  }
}
