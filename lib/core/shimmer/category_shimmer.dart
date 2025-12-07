import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../theming/colors.dart';

class CategoryShimmer extends StatelessWidget {
  const CategoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: SizedBox(
            width: 60.w,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double maxHeight = constraints.maxHeight.isFinite &&
                        constraints.maxHeight > 0
                    ? constraints.maxHeight
                    : 90.h;
                final double maxWidth =
                    constraints.maxWidth.isFinite && constraints.maxWidth > 0
                        ? constraints.maxWidth
                        : 60.w;
                final double avatarSize =
                    math.min(maxWidth, maxHeight * 0.65);
                final double spacing = math.max(
                  0.0,
                  math.min(maxHeight * 0.1, maxHeight - avatarSize),
                );
                final double textHeight =
                    math.max(0.0, maxHeight - avatarSize - spacing);

                return Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Shimmer.fromColors(
                      baseColor: ColorsManager.graybotton,
                      highlightColor: ColorsManager.white,
                      child: Container(
                        width: avatarSize,
                        height: avatarSize,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: spacing),
                    if (textHeight > 0)
                      Shimmer.fromColors(
                        baseColor: ColorsManager.graybotton,
                        highlightColor: ColorsManager.white,
                        child: Container(
                          width: avatarSize,
                          height: textHeight,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
