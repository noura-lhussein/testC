import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';

class TermsCheckbox extends StatefulWidget {
  const TermsCheckbox({super.key});

  @override
  State<TermsCheckbox> createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'حفظ معلومات تسجيل الدخول ؟',
          style: TextStyles.font12RegularDarkGray,
        ),
        Spacer(),
        Checkbox(
          value: isChecked,
          onChanged: (value) {
            setState(() {
              isChecked = value!;
            });
          },
          side: const BorderSide(color: ColorsManager.darkGray), // Border color
          checkColor: Colors.white,
          activeColor: ColorsManager.darkGray,
        ),
      ],
    );
  }
}
