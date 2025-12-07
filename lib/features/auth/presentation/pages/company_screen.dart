import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled/core/networking/routing/routes.dart';
import 'package:untitled/core/theming/colors.dart';
import 'package:untitled/core/widgets/setup_widgets.dart';

import '../../../../core/helpers/app_images.dart';
import '../../../../core/theming/styles.dart';

import '../bloc/auth_bloc.dart';
import '../widgets/common_header.dart';
import '../widgets/common_text_field.dart';
import '../widgets/footer_widget.dart';
import '../widgets/main_button.dart';


class CompanyDetailsScreen extends StatefulWidget {
  final String email;
  final String password;

  const CompanyDetailsScreen({
    super.key,
    required this.email,
    required this.password,
  });

  @override
  State<CompanyDetailsScreen> createState() => _CompanyDetailsScreenState();
}

class _CompanyDetailsScreenState extends State<CompanyDetailsScreen> {
  final TextEditingController _workspaceController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  Timer? _debounce;
  String? _tenantAvailabilityError;
  int? _selectedEditionId;  

  bool get isFormValid =>
      _workspaceController.text.isNotEmpty &&
      _firstNameController.text.isNotEmpty &&
      _lastNameController.text.isNotEmpty;

  bool get isTenantAvailable =>
      _tenantAvailabilityError == null && _workspaceController.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _workspaceController.addListener(_updateState);
    _firstNameController.addListener(_updateState);
    _lastNameController.addListener(_updateState);

    
    context.read<AuthBloc>().add(GetEditionsEvent());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _workspaceController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  void _updateState() {
    setState(() {});
  }

  void _checkTenantAvailability(String name) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    if (name.isEmpty) {
      setState(() => _tenantAvailabilityError = "Workspace name is required.");
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<AuthBloc>().add(CheckTenantAvailabilityEvent(name));
    });
  }

  void _registerAndLogin() {
    if (_selectedEditionId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No edition selected for registration")),
      );
      return;
    }

    const String timeZone = 'Asia/Damascus';

    context.read<AuthBloc>().add(
      RegisterTenantEvent(
        email: widget.email,
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        password: widget.password,
        editionId: _selectedEditionId!,
        tenantName: _workspaceController.text,
        timeZone: timeZone,
      ),
    );
  }

  void _authenticateUser(String tenantName) {
    const String timeZone = 'Asia/Damascus';

    context.read<AuthBloc>().add(
      AuthenticateEvent(
        email: widget.email,
        password: widget.password,
        tenantName: tenantName,
        timeZone: timeZone,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is EditionsLoadedState) {
           final editionsDataMap = state.result as Map<String, dynamic>?;

          if (editionsDataMap != null &&
              editionsDataMap.containsKey('editionsWithFeatures')) {
           
            final List<dynamic>? editionsList =
                editionsDataMap['editionsWithFeatures'] as List<dynamic>?;

            if (editionsList != null && editionsList.isNotEmpty) {
              final firstEditionItem = editionsList[0];

              if (firstEditionItem is Map &&
                  firstEditionItem.containsKey('edition')) {
                final edition = firstEditionItem['edition'];

                if (edition is Map && edition.containsKey('id')) {
                  final id = edition['id'];

               
                  if (id is num) {
                    _selectedEditionId = id.toInt();

                   
                    setState(() {});

                  
                  }
                }
              }
            }
          }
        } else if (state is TenantAvailableState) {
          setState(() {
            _tenantAvailabilityError = state.isAvailable
                ? null
                : "Tenant name is already taken.";
          });
        } else if (state is RegisterTenantSuccessState) {
          _authenticateUser(_workspaceController.text);
        } else if (state is LoginSuccessState) {
          context.go(Routes.thankYouScreen);
        } else if (state is AuthErrorState) {
          setupDialogResponse(context, state.message);
        }
      },
      builder: (context, state) {
        final bool isLoading = state is AuthLoadingState;

      
        final bool isButtonEnabled =
            isFormValid &&
            isTenantAvailable &&
            !isLoading &&
            _selectedEditionId != null;

       

        return Scaffold(
          backgroundColor: ColorsManager.white,
          bottomNavigationBar: Container(
            height: 70.h,
            padding: const EdgeInsets.all(8.0),
            child: const FooterWidget(),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 10,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CommonHeader(title: "Enter your company name"),
                    Text(
                      "Your company or team name",
                      style: TextStyles.font14RegularBlack,
                    ),
                    8.verticalSpace,
                    CommonTextField(
                      controller: _workspaceController,
                      hintText: "Workspace name*",
                      icon: Assets.imagesComp,
                      errorText: _tenantAvailabilityError,
                      onChanged: _checkTenantAvailability,
                      suffix: const Text(
                        ".workiom.com",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                    30.verticalSpace,
                    Text(
                      "Your first name",
                      style: TextStyles.font14RegularBlack,
                    ),
                    8.verticalSpace,
                    CommonTextField(
                      controller: _firstNameController,
                      hintText: "Enter Your First Name",
                      icon: Assets.imagesFrame,
                    ),
                    30.verticalSpace,
                    Text(
                      "Your last name",
                      style: TextStyles.font14RegularBlack,
                    ),
                    8.verticalSpace,
                    CommonTextField(
                      controller: _lastNameController,
                      hintText: "Enter Your Last Name",
                      icon: Assets.imagesFrame,
                    ),
                    50.verticalSpace,
                    MainButton(
                      text: isLoading ? "Loading..." : "Create Workspace",
                      enabled: isButtonEnabled,
                      onTap: isButtonEnabled ? _registerAndLogin : null,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
