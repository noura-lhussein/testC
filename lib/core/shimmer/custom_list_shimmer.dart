
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'product_shimmer.dart';

class CustomListShimmer extends StatelessWidget {
  const CustomListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 12.h),
      itemCount: 3,
      separatorBuilder: (_, __) => 12.verticalSpace,
      itemBuilder: (_, index) {
        return ProductShimmer(
          height: 100.h,
        );
      },
    );
  }
}

class CustomListShimmerHorizontal extends StatelessWidget {
  const CustomListShimmerHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 12.h),
      itemCount: 3,
      separatorBuilder: (_, __) => 12.verticalSpace,
      itemBuilder: (_, index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: ProductShimmer(
            width: 120.w,
          ),
        );
      },
    );
  }
}

class CustomGridShimmer extends StatelessWidget {
  const CustomGridShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 12.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.665,
      ),
      itemCount: 5,
      itemBuilder: (context, index) {
        return ProductShimmer(
          width: 120.w,
        );
      },
    );
  }
}
