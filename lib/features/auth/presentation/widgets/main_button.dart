import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';

class MainButton extends StatelessWidget {
  final String text;
  final bool enabled;
  final VoidCallback? onTap;

  const MainButton({
    super.key,
    required this.text,
    required this.enabled,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: enabled ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5B85F7),
          disabledBackgroundColor: Colors.grey.shade400,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(text, style: TextStyles.font15SemiBoldWhite),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: ColorsManager.tranWhite,
              ),
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              child: const Icon(Icons.keyboard_return, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
