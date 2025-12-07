import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/helpers/app_images.dart';

class CommonHeader extends StatelessWidget {
  final String title;
  final String? namePage;

  const CommonHeader({super.key, required this.title, this.namePage});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              child: const Icon(
                Icons.arrow_back_ios,
                color: ColorsManager.appColor,
              ),
              onTap: () => Navigator.pop(context),
            ),
            10.horizontalSpace,
            if (namePage != null)
              Text(namePage!, style: TextStyles.font17RegularAppColor),
          ],
        ),
        20.verticalSpace,
        Text(title, style: TextStyles.font22SemiBoldBlack),
        10.verticalSpace,

        Row(
          children: [
            Text(
              "Let's start an amazing journey!",
              style: TextStyles.font17RegularAppColor.copyWith(
                color: ColorsManager.darkGray,
              ),
            ),
            SvgPicture.asset(Assets.imagesHi),
          ],
        ),
        SizedBox(height: 50.h),
      ],
    );
  }
}
