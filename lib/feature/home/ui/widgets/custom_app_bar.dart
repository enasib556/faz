import 'package:faz/feature/home/ui/widgets/person_info.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/images_path.dart';
import 'custom_contaier_icons.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      CircleAvatar(
        radius: 30,
        backgroundImage: AssetImage(IMAGES_PATH.profile),
      ),
      const SizedBox(width: 8),
      PersonInfo(),
      const Spacer(),
      CustomContaierIcons(iconData: Icons.notifications_none),
      const SizedBox(width: 12),
      CustomContaierIcons(iconData: Icons.bookmark_border),
    ],
        );
  }
}
