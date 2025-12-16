import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled/core/helpers/prints.dart';
import 'package:untitled/core/widgets/app_text_button.dart';
import 'package:untitled/core/widgets/app_text_form_field.dart';
import 'package:untitled/core/widgets/setup_widgets.dart';

import '../../../../core/helpers/app_images.dart';
import '../../../../core/helpers/validator.dart';
import '../../../../core/networking/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';

import '../bloc/auth_bloc.dart';
import '../widgets/terms_checkbox.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthenticateEvent(
          userID: _userController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.white,
      bottomNavigationBar: SafeArea(
        child: Text(
          'نسيت كلمة السر ؟',
          style: TextStyles.font16MediumAppColor,
          textAlign: TextAlign.center,
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
                  ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('success login')));
          } else if (state is AuthErrorState) {
     
    
            setupDialogResponse(context, state.message);
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoadingState;

          return SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      50.verticalSpace,
                      Image.asset(
                        Assets.imagesLogo,
                        width: 180.w,
                        height: 180.h,
                      ),
                      30.verticalSpace,

                      /// Username
                      AppTextFormField(
                        controller: _userController,
                        hintText: 'اسم المستخدم',
                        validator: (value) => Validator.validatorNotEmpty,
                      ),

                      10.verticalSpace,

                      /// Password
                      AppTextFormField(
                        controller: _passwordController,
                        hintText: 'كلمة المرور',
                        isObscureText: true,
                        maxLines: 1,
                        validator: (value) => Validator.validatorPassword,
                      ),

                      20.verticalSpace,

                      /// Login Button
                      AppTextButton(
                        onPressed: isLoading ? null : _onLoginPressed,
                        backgroundColor: ColorsManager.appColor,
                        widget: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                'تسجيل الدخول',
                                style: TextStyles.font16MediumWhite,
                              ),
                      ),

                      20.verticalSpace,
                      TermsCheckbox(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
