import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../helpers/spacing.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';
import 'app_text_button.dart';

class AppConfirmationDialog extends StatelessWidget {
  const AppConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmText,
    required this.cancelText,
    required this.onConfirm,
    required this.onCancel,
    this.icon,
    this.iconColor,
    this.iconBackgroundColor,
    this.confirmButtonColor,
    this.cancelButtonColor,
    this.titleTextStyle,
    this.messageTextStyle,
    this.confirmTextStyle,
    this.cancelTextStyle,
  });

  final String title;
  final String message;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;
  final IconData? icon;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final Color? confirmButtonColor;
  final Color? cancelButtonColor;
  final TextStyle? titleTextStyle;
  final TextStyle? messageTextStyle;
  final TextStyle? confirmTextStyle;
  final TextStyle? cancelTextStyle;

  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    IconData? icon,
    Color? iconColor,
    Color? iconBackgroundColor,
    Color? confirmButtonColor,
    Color? cancelButtonColor,
    TextStyle? titleTextStyle,
    TextStyle? messageTextStyle,
    TextStyle? confirmTextStyle,
    TextStyle? cancelTextStyle,
    bool barrierDismissible = false,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AppConfirmationDialog(
        title: title,
        message: message,
        confirmText: confirmText,
        cancelText: cancelText,
        icon: icon,
        iconColor: iconColor,
        iconBackgroundColor: iconBackgroundColor,
        confirmButtonColor: confirmButtonColor,
        cancelButtonColor: cancelButtonColor,
        titleTextStyle: titleTextStyle,
        messageTextStyle: messageTextStyle,
        confirmTextStyle: confirmTextStyle,
        cancelTextStyle: cancelTextStyle,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final iconWidget = icon == null
        ? null
        : Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: (iconBackgroundColor ?? ColorsManager.appColor.withOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor ?? ColorsManager.appColor,
              size: 32.w,
            ),
          );

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: ColorsManager.white,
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (iconWidget != null) ...[
              iconWidget,
              verticalSpace(20.h),
            ],
            Text(
              title,
              style: titleTextStyle ?? TextStyles.font16BoldAppColor,
              textAlign: TextAlign.center,
            ),
            verticalSpace(12.h),
            Text(
              message,
              style: messageTextStyle ?? TextStyles.font14RegularDarkGray,
              textAlign: TextAlign.center,
            ),
            verticalSpace(24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: AppTextButton(
                    onPressed: onCancel,
                    backgroundColor: cancelButtonColor ?? Colors.grey.shade100,
                    widget: Text(
                      cancelText,
                      style: cancelTextStyle ?? TextStyles.font16MediumAppColor,
                    ),
                    buttonHeight: 45.h,
                    verticalPadding: 0,
                    borderRadius: 12.r,
                  ),
                ),
                horizontalSpace(12.w),
                Expanded(
                  child: AppTextButton(
                    backgroundColor: confirmButtonColor ?? ColorsManager.red,
                    onPressed: onConfirm,
                    widget: Text(
                      confirmText,
                      style: confirmTextStyle ?? TextStyles.font16MediumWhite,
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
    );
  }
}
