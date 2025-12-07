import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/helpers/app_images.dart';
import '../../../../core/networking/routing/routes.dart';

import '../../../../core/theming/styles.dart';

import '../../domain/entities/PasswordComplexity.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/common_header.dart';
import '../widgets/common_text_field.dart';
import '../widgets/footer_widget.dart';
import '../widgets/main_button.dart';

class SignupScreen extends StatefulWidget {
  final String email;

  const SignupScreen({super.key, required this.email});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();


  PasswordComplexity _rules = PasswordComplexity(
    requireDigit: false,
    requireLowercase: false,
    requireNonAlphanumeric: false,
    requireUppercase: true,
    requiredLength: 7,
  );

  bool _obscureText = true;

  // Real-time validation status
  bool _hasMinLength = false;
  bool _hasUpperCase = false;
  bool _hasLowerCase = false;
  bool _hasDigit = false;
  bool _hasSpecialChar = false;

  @override
  void initState() {
    super.initState();
    _emailController.text = widget.email;
    _passController.addListener(_validatePassword);
    

    context.read<AuthBloc>().add(GetPasswordComplexityEvent());
  }

  void _validatePassword() {
    final val = _passController.text;
    setState(() {
      _hasMinLength = val.length >= _rules.requiredLength;
      _hasUpperCase = !_rules.requireUppercase || val.contains(RegExp(r'[A-Z]'));
      _hasLowerCase = !_rules.requireLowercase || val.contains(RegExp(r'[a-z]'));
      _hasDigit = !_rules.requireDigit || val.contains(RegExp(r'[0-9]'));
      _hasSpecialChar = !_rules.requireNonAlphanumeric || val.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    });
  }

  bool get _isFormValid => _hasMinLength && _hasUpperCase && _hasLowerCase && _hasDigit && _hasSpecialChar && _passController.text.isNotEmpty;

 
  double get _strengthProgress {
    if (_passController.text.isEmpty) return 0.0;
    int criteriaMet = 0;
    int totalCriteria = 0;

    if (_rules.requiredLength > 0) { totalCriteria++; if (_hasMinLength) criteriaMet++; }
    if (_rules.requireUppercase) { totalCriteria++; if (_hasUpperCase) criteriaMet++; }
    if (_rules.requireLowercase) { totalCriteria++; if (_hasLowerCase) criteriaMet++; }
    if (_rules.requireDigit) { totalCriteria++; if (_hasDigit) criteriaMet++; }
    if (_rules.requireNonAlphanumeric) { totalCriteria++; if (_hasSpecialChar) criteriaMet++; }

    if (totalCriteria == 0) return 1.0;
    return criteriaMet / totalCriteria;
  }

  Color get _strengthColor {
    if (_isFormValid) return Colors.green;
    if (_strengthProgress > 0) return Colors.orangeAccent;
    return Colors.grey.shade300;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is PasswordComplexityLoadedState) {
          setState(() {
            _rules = state.rules;
          });
          _validatePassword(); // Re-validate with new rules
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoadingState;

        return Scaffold(
          backgroundColor: Colors.white,
          bottomNavigationBar: const SizedBox(height: 70, child: FooterWidget()),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CommonHeader(title: "Enter a strong password"),
                  
                  // Email Field (Read Only)
                  Text("Your work email", style: TextStyles.font14RegularBlack),
                  8.verticalSpace,
                  CommonTextField(
                    controller: _emailController,
                    hintText: "",
                    readOnly: true,
                    icon: Assets.imagesMes,
                    suffix: const Icon(Icons.cancel_outlined, color: Colors.grey),
                  ),
                  
                  30.verticalSpace,
                  
                  // Password Field
                  Text("Your password", style: TextStyles.font14RegularBlack),
                  8.verticalSpace,
                  CommonTextField(
                    controller: _passController,
                    hintText: "**************",
                    obscure: _obscureText,
                    icon: Assets.imagesLoc,
                    suffix: IconButton(
                      icon: Icon(_obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                      onPressed: () => setState(() => _obscureText = !_obscureText),
                    ),
                  ),
                  
                  20.verticalSpace,

                  // Progress Bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: _strengthProgress,
                      backgroundColor: Colors.grey.shade200,
                      color: _strengthColor,
                      minHeight: 6,
                    ),
                  ),
                  
                  10.verticalSpace,

                  // Strength Text
                  Row(
                    children: [
                      Icon(
                        _isFormValid ? Icons.check_circle : Icons.warning_amber_rounded,
                        color: _strengthColor, 
                        size: 20
                      ),
                      5.horizontalSpace,
                      Text(
                        _isFormValid ? "Strong Password" : "Not enough strong",
                        style: TextStyle(color: _strengthColor, fontWeight: FontWeight.bold, fontSize: 13),
                      )
                    ],
                  ),

                  15.verticalSpace,

                 
                  if (_rules.requiredLength > 0)
                    _buildValidationRow(_hasMinLength, "Passwords must have at least ${_rules.requiredLength} characters"),
                  if (_rules.requireUppercase)
                    _buildValidationRow(_hasUpperCase, "Passwords must have at least one uppercase ('A'-'Z')."),
                  if (_rules.requireLowercase)
                    _buildValidationRow(_hasLowerCase, "Passwords must have at least one lowercase ('a'-'z')."),
                  if (_rules.requireDigit)
                    _buildValidationRow(_hasDigit, "Passwords must have at least one digit ('0'-'9')."),
                  if (_rules.requireNonAlphanumeric)
                    _buildValidationRow(_hasSpecialChar, "Passwords must have at least one special character."),

                  40.verticalSpace,

                  MainButton(
                    text: isLoading ? "Loading..." : "Confirm password",
                    enabled: _isFormValid && !isLoading,
                    onTap: () {
                      context.pushNamed(
                        Routes.companyDetailsScreen,
                        extra: {
                          'email': widget.email,
                          'password': _passController.text,
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildValidationRow(bool isValid, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5.0),
      child: Row(
        children: [
          Icon(isValid ? Icons.check : Icons.close, color: isValid ? Colors.green : Colors.red, size: 16),
          8.horizontalSpace,
          Expanded(child: Text(text, style: const TextStyle(color: Colors.grey, fontSize: 12))),
        ],
      ),
    );
  }
}