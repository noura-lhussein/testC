import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/app_images.dart';
import '../../../../core/theming/styles.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key, });
 
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
      
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Stay organized with ",
              style: TextStyles.font15RegularDarkGray,
            ),
            SvgPicture.asset(Assets.imagesLogo, height: 35.h),
          ],
        ),
      ],
    );
  }
}
