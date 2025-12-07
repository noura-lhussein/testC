import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? icon;
  final Widget? suffix;
  final bool readOnly;
  final bool obscure;
  final Function(String)? onChanged;
  final String? errorText;

  const CommonTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.icon,
    this.suffix,
    this.readOnly = false,
    this.obscure = false,
    this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      // استخدام Column لتكديس حقل الإدخال ورسالة الخطأ
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          // الصف الأصلي الذي يحتوي على الأيقونة وحقل الإدخال
          children: [
            if (icon != null) SvgPicture.asset(icon!),
            if (icon != null) 10.horizontalSpace,

            Expanded(
              child: TextField(
                controller: controller,
                readOnly: readOnly,
                obscureText: obscure,
                onChanged: onChanged,
                decoration: InputDecoration(
                  suffixIcon: suffix,
                  hintText: hintText,
                  border: const UnderlineInputBorder(),
                  
                  // استخدام errorText لتفعيل النمط الأحمر لـ UnderlineInputBorder
                  // مع إخفاء النص الافتراضي للخطأ (height: 0) لتجنب تمدد الحقل
                  errorText: errorText != null ? ' ' : null,
                  errorStyle: const TextStyle(height: 0, fontSize: 0),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
        // عرض رسالة الخطأ كنص منفصل أسفل الصف للحفاظ على المحاذاة
        if (errorText != null)
          Padding(
            // يجب ضبط Padding ليتوافق مع وجود الأيقونة
            // 34.w افتراضية لـ Svg + Space (24 + 10)
            padding: EdgeInsets.only(left: (icon != null ? 34.w : 0), top: 4.0),
            child: Text(
              errorText!,
              style: TextStyle(
                color: Colors.red.shade700,
                fontSize: 12.sp,
              ),
            ),
          ),
      ],
    );
  }
}