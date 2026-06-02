import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';

class CustomContaierIcons extends StatelessWidget {
  final IconData iconData;
  const CustomContaierIcons({super.key, required this.iconData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.lighterGrey,
        ),
      ),
      child: Icon(
        iconData,
        color: AppColors.darkBlack,
      ),
    );
  }
}
