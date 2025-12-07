import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../helpers/spacing.dart';
import '../theming/colors.dart';



class CustomDialog extends StatelessWidget {
  final String bodyText;
  
  final String buttonText;
  const CustomDialog(
      {super.key,
      required this.bodyText,
    
      required this.buttonText});
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      contentPadding: EdgeInsets.fromLTRB(19.w, 31.h, 17.w, 7.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
      ),
      content: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(30.sp),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: EdgeInsets.fromLTRB(0, 0, 0, 20.h),
                  child: Icon(
                    Icons.error_outline_rounded,
                    color: ColorsManager.appColor,
                    size: 60.sp,
                  ),

                ),
                Text(
                  bodyText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.115.h,
                    color: Colors.black,
                  ),
                ),
                verticalSpace(50.h),
                InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Container(
                    margin: EdgeInsets.fromLTRB(36.5.w, 0.h, 36.5.w, 0.h),
                    width: double.infinity,
                    height: 33.h,
                    decoration: BoxDecoration(
                      color: ColorsManager.appColor,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        buttonText,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          height: 1.115.h,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
