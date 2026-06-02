import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/images_path.dart';

class CustimImageTrip extends StatelessWidget {
  const CustimImageTrip({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(20),
      ),
      child: Stack(
        children: [
          Image.asset(
            IMAGES_PATH.daufltImg,
            width: double.infinity,
            height: 192.h,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: 12,
            right: 12,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.favorite_border,
                color: Colors.black,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
