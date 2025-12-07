import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../theming/colors.dart';
import '../theming/styles.dart';
import '../helpers/spacing.dart';
import 'app_text_button.dart';

class LanguageSelectionDialog extends StatelessWidget {
  const LanguageSelectionDialog({
    super.key,
    this.onCancel,
    this.onSelectArabic,
    this.onSelectEnglish,
    this.currentLanguage,
  });

  final VoidCallback? onCancel;
  final VoidCallback? onSelectArabic;
  final VoidCallback? onSelectEnglish;
  final String? currentLanguage;

  static Future<String?> show(BuildContext context, String currentLanguage) {
    return showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (context) => LanguageSelectionDialog(
        currentLanguage: currentLanguage,
        onCancel: () => Navigator.of(context).pop(null),
        onSelectArabic: () => Navigator.of(context).pop('ar'),
        onSelectEnglish: () => Navigator.of(context).pop('en'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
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
                color: ColorsManager.appColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.language_outlined,
                color: ColorsManager.appColor,
                size: 32.w,
              ),
            ),
            verticalSpace(20.h),

            // Title
            Text(
              'languageDialog.selectLanguage'.tr(),
              style: TextStyles.font16BoldAppColor,
              textAlign: TextAlign.center,
            ),
            verticalSpace(12.h),

            // Message
            Text(
              'languageDialog.selectLanguageMessage'.tr(),
              style: TextStyles.font14RegularGrayButton,
              textAlign: TextAlign.center,
            ),
            verticalSpace(24.h),

            // Language Options
            _buildLanguageOption(
              context: context,
              languageCode: 'ar',
              languageName: 'languageDialog.arabic'.tr(),
              isSelected: currentLanguage == 'ar',
              onTap: onSelectArabic ?? () => Navigator.of(context).pop('ar'),
            ),
            verticalSpace(12.h),
            _buildLanguageOption(
              context: context,
              languageCode: 'en',
              languageName: 'languageDialog.english'.tr(),
              isSelected: currentLanguage == 'en',
              onTap: onSelectEnglish ?? () => Navigator.of(context).pop('en'),
            ),
            verticalSpace(20.h),

            // Cancel Button
            AppTextButton(
              onPressed: onCancel ?? () => Navigator.of(context).pop(null),
              backgroundColor: Colors.grey[100],
              widget: Text(
                'languageDialog.cancel'.tr(),
                style: TextStyles.font16MediumAppColor,
              ),
              buttonHeight: 45.h,
              verticalPadding: 0,
              borderRadius: 12.r,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String languageCode,
    required String languageName,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsManager.appColor.withValues(alpha: 0.1)
              : Colors.grey[50],
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? ColorsManager.appColor : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Flag icon or language indicator
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: isSelected ? ColorsManager.appColor : Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  languageCode.toUpperCase(),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[600],
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ),
            horizontalSpace(12.w),
            // Language name
            Expanded(
              child: Text(
                languageName,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? ColorsManager.appColor : Colors.black87,
                ),
              ),
            ),
            // Check icon if selected
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: ColorsManager.appColor,
                size: 24.w,
              ),
          ],
        ),
      ),
    );
  }
}
