import 'package:faz/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_colors.dart';

class HomeTabs extends StatelessWidget {
  const HomeTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      width: double.infinity.w,
      decoration: BoxDecoration(
        color: AppColors.lighter2Grey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TabBar(
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 5,
        ),
        indicator: BoxDecoration(
          color: AppColors.lightGreen,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.darkGreen,
            width: 1.71,
          ),
        ),
        labelColor: AppColors.darkBlack,
        unselectedLabelColor: AppColors.darkBlack,
        labelStyle: AppTextStyles.font14MediumDarkBlackTajawal,
        tabs: const [
          Tab(text: 'عروض رحلات'),
          Tab(text: 'شقق وأماكن'),
          Tab(text: 'فنادق'),
        ],
      )
    );
  }
}