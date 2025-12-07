import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theming/colors.dart';



class CustomShimmer extends StatelessWidget {
  const CustomShimmer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
     baseColor: ColorsManager.graybotton,
                highlightColor: ColorsManager.white,
      child: child,
    );
  }
}
