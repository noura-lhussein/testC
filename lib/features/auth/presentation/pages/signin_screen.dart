

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/helpers/app_images.dart';
import '../../../../core/networking/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';



import '../bloc/auth_bloc.dart';
import '../widgets/common_header.dart';
import '../widgets/footer_widget.dart';
import '../widgets/main_button.dart';

class SigninScreen extends StatelessWidget {
 const SigninScreen({super.key});

 void _checkLoginStatus(BuildContext context) {
 
  context.read<AuthBloc>().add(GetCurrentLoginInfoEvent());
 }

 @override
 Widget build(BuildContext context) {
 
  _checkLoginStatus(context);

  return BlocListener<AuthBloc, AuthState>(
   listener: (context, state) {
    if (state is CurrentLoginInfoLoadedState) {
    
     final data = state.data;
    
     if (data['user'] != null) {
     } 
    }
   },
   child: Scaffold(
    bottomNavigationBar: Container(
     height: 70.h,
     padding: const EdgeInsets.all(8.0),
     child: const FooterWidget(),
    ),
    backgroundColor: ColorsManager.white,
    body: SafeArea(
     child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
      child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
        const CommonHeader(
         title: "Create your free account",
         namePage: "Sign in",
        ),

        const Spacer(),

     
        Container(
         width: double.infinity,
         height: 55.h,
         decoration: BoxDecoration(
          color: ColorsManager.gray,
          borderRadius: BorderRadius.circular(16),
         ),
         child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           SvgPicture.asset(Assets.imagesGoogle),
           10.horizontalSpace,
           Text(
            "Continue with Google",
            style: TextStyles.font15SemiBoldBlack,
           ),
          ],
         ),
        ),
        20.verticalSpace,
        Center(
         child: Text("Or", style: TextStyles.font12RegularDarkGray),
        ),
        20.verticalSpace,

        MainButton(
         text: "Continue with email",
         enabled: true,
         onTap: () => context.pushNamed(
          Routes.signUpScreen,
        
          extra: {'email': 'reem.alfattal@tech_deal.com'}, 
         ),
        ),
        20.verticalSpace,

        Center(
         child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
           style: TextStyles.font12RegularDarkGray,
           children: [
            const TextSpan(text: "By signing up, you agree "),
            TextSpan(
             text: "Terms Of Service",
             style: TextStyles.font12RegularDarkGray.copyWith(
              decoration: TextDecoration.underline,
             ),
            ),
            const TextSpan(text: "\nAnd "),
            TextSpan(
             text: "Privacy Policy",
             style: TextStyles.font12RegularDarkGray.copyWith(
              decoration: TextDecoration.underline,
             ),
            ),
           ],
          ),
         ),
        ),
        const Spacer(),
        Row(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
          SvgPicture.asset(Assets.imagesGlobal),
          const SizedBox(width: 5),
          Text("English", style: TextStyles.font12RegularDarkGray),
          const Icon(
           Icons.arrow_drop_down,
           color: ColorsManager.darkGray,
          ),
         ],
        ),
        SizedBox(height: 10.h),
       ],
      ),
     ),
    ),
   ),
  );
 }
}