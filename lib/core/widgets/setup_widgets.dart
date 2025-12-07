import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';


import '../theming/colors.dart';
import 'dialog_custom.dart';

void setupSpinKitDialog(BuildContext context) {
  showDialog(
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    context: context,
    builder: (context) => const Center(
      child: SpinKitThreeBounce(
        color: ColorsManager.appColor,
      ),
    ),
  );
}

Widget setupSpinKitWidget({Color? color}) {
  return Center(
    child: SpinKitThreeBounce(
      size: 20.sp,
      color: color??ColorsManager.white,
    ),
  );
}

void setupDialogResponse(BuildContext context, String message) {
  showDialog(
      context: context,
      builder: (context) => CustomDialog(
            buttonText: 'ok'.tr(),
            bodyText: message,
          ));
}
