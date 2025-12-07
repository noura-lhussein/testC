import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../helpers/spacing.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';
import 'app_text_button.dart';

class ServerErrorView extends StatelessWidget {
  const ServerErrorView({
    super.key,
    this.title,
    this.message,
    this.onRetry,
    this.padding,
    this.height,
  });

  final String? title;
  final String? message;
  final VoidCallback? onRetry;
  final EdgeInsetsGeometry? padding;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final String resolvedTitle = title ?? 'errorState.title'.tr();
    final String resolvedMessage = message ?? 'errorState.subtitle'.tr();
    final String retryLabel = 'errorState.retry'.tr();

    final Column content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(18.w),
          decoration: BoxDecoration(
            color: ColorsManager.appColor.withOpacity(0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.cloud_off_outlined,
            color: ColorsManager.appColor,
            size: 36.w,
          ),
        ),
        verticalSpace(18),
        Text(
          resolvedTitle,
          style: TextStyles.font16SemiBoldBlack,
          textAlign: TextAlign.center,
        ),
        verticalSpace(10),
        Text(
          resolvedMessage,
          style: TextStyles.font14RegularDarkGray.copyWith(
            color: ColorsManager.lightGrayforfields,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        if (onRetry != null) ...[
          verticalSpace(24),
          SizedBox(
            width: 170.w,
            child: AppTextButton(
              backgroundColor: ColorsManager.appColor,
              onPressed: onRetry!,
              widget: Text(
                retryLabel,
                style: TextStyles.font14MediumWhite,
              ),
            ),
          ),
        ],
      ],
    );

    return SizedBox(
      height: height,
      child: Center(
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: 28.w),
          child: content,
        ),
      ),
    );
  }
}

