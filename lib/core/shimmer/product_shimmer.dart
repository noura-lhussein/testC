
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theming/colors.dart';
import 'custom_shimmer.dart';

class ProductShimmer extends StatelessWidget {
  const ProductShimmer({super.key , this.height, this.width});
  final double? height;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return CustomShimmer(
      child: Container(
        width:width?? double.infinity,
        height: height ?? 130.h,
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: ColorsManager.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4.r,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }
}
