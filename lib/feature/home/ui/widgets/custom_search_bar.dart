import 'package:faz/core/utils/app_text_styles.dart';
import 'package:faz/core/utils/images_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_colors.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.lighter2Grey,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.lighterGrey,
          width: 1.71,
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            IMAGES_PATH.searchIcon,
            width: 15,
            height: 15,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                hintText: 'ابحث عن الوجهة أو العرض',
                hintStyle: AppTextStyles
                    .font20RegularDarkBlackTajawal
                    .copyWith(
                  fontSize: 14,
                  color: AppColors.lightGrey,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
              style: AppTextStyles
                  .font20RegularDarkBlackTajawal
                  .copyWith(
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(width: 10),

          SvgPicture.asset(
            IMAGES_PATH.micIcon,
            width: 18,
            height: 18,
          ),

          const SizedBox(width: 10),

          SvgPicture.asset(
            IMAGES_PATH.filterIcon,
            width: 20,
            height: 20,
          ),
        ],
      ),
    );
  }
}