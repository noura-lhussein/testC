import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/theming/colors.dart';
import '../../core/theming/styles.dart';

class AppTextFormField extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? inputTextStyle;
  final TextStyle? hintStyle;
  final String hintText;
  final TextStyle? labelStyle;
  final String? labelText;
  final bool? isObscureText;
  final bool? isBox;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextAlign? isleft;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final Function(String?)? validator;
  final Function(String?)? onFieldSubmitted;
  final Function(String?)? onChanged;
  final Function()? onTap;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final int? maxLines;
  final int? maxLength;

  final BorderRadius? borderRadius;
  final Color? borderColor;
  final bool showVisibilityToggle;
  final String? Function(String?)? customValidator;
  const AppTextFormField({
    super.key,
    this.contentPadding,
    this.focusedBorder,
    this.enabledBorder,
    this.inputTextStyle,
    this.hintStyle,
    this.labelStyle,
    required this.hintText,
    this.labelText,
    this.isObscureText,
    this.suffixIcon,
    this.prefixIcon,
    this.backgroundColor,
    this.controller,
    this.isBox,
    this.readOnly,
    this.validator,
    this.onFieldSubmitted,
    this.onChanged,
    this.onTap,
    this.keyboardType,
    this.isleft,
    this.maxLines,
    this.maxLength,
    this.borderRadius,
    this.borderColor,
    this.showVisibilityToggle = false,
    this.customValidator,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(10.r);
    final color = borderColor ?? ColorsManager.graybotton;

    final isPasswordField = isObscureText == true || showVisibilityToggle;
    final _obscureText = isPasswordField ? ValueNotifier<bool>(true) : null;

    return ValueListenableBuilder<bool>(
      valueListenable: _obscureText ?? ValueNotifier<bool>(false),
      builder: (context, isObscured, child) {
        return TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          maxLength: maxLength,
          maxLines: maxLines,
          textAlign: isleft ?? TextAlign.start,
          readOnly: readOnly ?? false,
          keyboardType: keyboardType ?? TextInputType.emailAddress,
          cursorColor: ColorsManager.black,
          controller: controller,
          decoration: InputDecoration(
            isDense: true,
            contentPadding:
                contentPadding ??
                EdgeInsets.symmetric(horizontal: 15.w, vertical: 13.h),
            focusedBorder:
                focusedBorder ??
                OutlineInputBorder(
                  borderRadius: radius,
                  borderSide: BorderSide(color: ColorsManager.black),
                ),
            enabledBorder:
                enabledBorder ??
                OutlineInputBorder(
                  borderRadius: radius,
                  borderSide: BorderSide(color: color),
                ),
            errorBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: Colors.red),
            ), //lightGrayforfields
            hintStyle: hintStyle ?? TextStyles.font14LightLightGrayforfields,
            hintText: hintText,
            labelStyle: labelStyle ?? TextStyles.font16LightLightGray,
            labelText: labelText,
            suffixIcon: isPasswordField
                ? IconButton(
                    icon: Icon(
                      isObscured ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xFFE0E0E0),
                    ),
                    onPressed: () {
                      if (_obscureText != null) {
                        _obscureText.value = !_obscureText.value;
                      }
                    },
                  )
                : suffixIcon,
            prefixIcon: prefixIcon,
            prefixIconConstraints: isBox == null
                ? null
                : BoxConstraints(maxHeight: 20.h, maxWidth: 200.w),
            fillColor: backgroundColor ?? Colors.white,
            filled: true,
          ),
          obscureText: isPasswordField ? isObscured : (isObscureText ?? false),
          style: inputTextStyle ?? TextStyles.font14RegularBlack,
          validator: (value) {
            if (customValidator != null) return customValidator!(value);
            if (validator != null) return validator!(value);
            return null;
          },
          onChanged: onChanged,
          onTap: onTap,
          onFieldSubmitted: onFieldSubmitted,
        );
      },
    );
  }
}
