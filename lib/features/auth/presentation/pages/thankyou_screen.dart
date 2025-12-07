import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/helpers/app_images.dart';
import '../../../../core/theming/styles.dart';
import '../widgets/footer_widget.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 70.h,
        padding: const EdgeInsets.all(8.0),
        child: FooterWidget(),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Spacer(flex: 1),

              Text(
                "Thank you for choosing",
                style: TextStyles.font22SemiBoldBlack,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  30.horizontalSpace,
                  Text("Workiom", style: TextStyles.font22SemiBoldBlack),
                  SvgPicture.asset(Assets.imagesIcon, height: 40),
                ],
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
