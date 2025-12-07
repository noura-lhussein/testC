
// import '../../core/helpers/extensions.dart';
// import '../../core/helpers/spacing.dart';
// import '../../core/localization/locale_keys.dart';

// import '../../core/widgets/app_text_button.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../core/theming/colors.dart';
// import '../../core/theming/styles.dart';
// import 'package:get/get_utils/get_utils.dart';

// class DialogExit extends StatefulWidget {
//   const DialogExit({
//     super.key,
//   });

//   @override
//   DialogExitState createState() => DialogExitState();
// }

// class DialogExitState extends State<DialogExit> {
//   bool isOpen = false;
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       // insetPadding: EdgeInsets.fromLTRB(20.w, 500.h, 20.w, 7.h),
//       child: SingleChildScrollView(
//           child: Container(
//         padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 7.h),
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10.r),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black,
//               offset: const Offset(0, 5),
//               blurRadius: 28.r,
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             verticalSpace(20.h),
//             SizedBox(
//                 height: 50.h,
//                 width: 100.w,
//                 child: const Icon(
//                   Icons.back_hand_outlined,
//                   color: ColorsManager.appColor,
//                 )),
//             verticalSpace(20.h),
//             Text(
//               LocaleKeys.sureExit.tr,
//               style: TextStyles.font14BoldLightBlack,
//             ),
//             verticalSpace(50.h),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 AppTextButton(
//                   onPressed: () async {
//                     SystemNavigator.pop();
//                   },
//                   widget: Text(
//                     LocaleKeys.exit.tr,
//                     style: TextStyles.font12RegularLightBlack
//                         .copyWith(color: Colors.white),
//                   ),
//                   buttonHeight: 30.h,
//                   buttonWidth: 100.w,
//                   verticalPadding: 0,
//                   borderRadius: 10.r,
//                 ),
//                 AppTextButton(
//                   onPressed: () {
//                     context.pop();
//                   },
//                   backgroundColor: Colors.transparent,
//                   widget: Text(
//                     LocaleKeys.cancel.tr,
//                     style: TextStyles.font12RegularLightBlack,
//                   ),
//                   buttonHeight: 30.h,
//                   buttonWidth: 100.w,
//                   verticalPadding: 0,
//                   borderRadius: 10.r,
//                 ),
//               ],
//             ),
//             verticalSpace(10.h),
//           ],
//         ),
//       )),
//     );
//   }
// }
