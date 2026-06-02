import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';

class PersonInfo extends StatelessWidget {
  const PersonInfo ({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('محمد أحمد', style: AppTextStyles.font20RegularDarkBlackTajawal,
        ),
        Row(
          textDirection: TextDirection.rtl,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on_outlined, color: AppColors.lightGrey, size: 16),
            const SizedBox(width: 4),
            Text('القاهرة، مصر', style: AppTextStyles.font16RegularLightGreyTajawal)
          ],)
      ],
    );
  }
}
