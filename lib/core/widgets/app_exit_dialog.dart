import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../theming/colors.dart';
import '../theming/styles.dart';
import '../helpers/spacing.dart';
import 'app_text_button.dart';

class AppExitDialog extends StatelessWidget {
  const AppExitDialog({
    Key? key,
    this.onCancel,
    this.onConfirm,
  }) : super(key: key);

  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;

  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AppExitDialog(
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false, // Prevent dismissing by back button
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20.r,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: ColorsManager.appColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.exit_to_app_outlined,
                  color: ColorsManager.appColor,
                  size: 32.w,
                ),
              ),
              verticalSpace(20.h),

              // Title
              Text(
                'exitDialog.exitConfirmation'.tr(),
                style: TextStyles.font16BoldAppColor,
                textAlign: TextAlign.center,
              ),
              verticalSpace(12.h),

              // Message
              Text(
                'exitDialog.exitConfirmationMessage'.tr(),
                style: TextStyles.font14RegularGrayButton,
                textAlign: TextAlign.center,
              ),
              verticalSpace(24.h),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Cancel Button
                  Expanded(
                    child: AppTextButton(
                      onPressed:
                          onCancel ?? () => Navigator.of(context).pop(false),
                      backgroundColor: Colors.grey[100],
                      widget: Text(
                        'exitDialog.cancel'.tr(),
                        style: TextStyles.font16MediumAppColor,
                      ),
                      buttonHeight: 45.h,
                      verticalPadding: 0,
                      borderRadius: 12.r,
                    ),
                  ),
                  horizontalSpace(12.w),
                  // Exit Button
                  Expanded(
                    child: AppTextButton(
                      onPressed: onConfirm ??
                          () {
                            SystemNavigator.pop();
                          },
                      widget: Text(
                        'exitDialog.exit'.tr(),
                        style: TextStyles.font16MediumWhite,
                      ),
                      buttonHeight: 45.h,
                      verticalPadding: 0,
                      borderRadius: 12.r,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
