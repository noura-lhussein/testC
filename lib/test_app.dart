import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../core/networking/routing/app_router.dart';

import 'core/helpers/database_helper_user.dart';
import 'core/response/bloc/app_bloc.dart';
import 'core/theming/theme.dart';

class TestApp extends StatefulWidget {
  final AppRouter appRouter;


  const TestApp({super.key, required this.appRouter, });

  @override
  State<TestApp> createState() => _TestAppState();
}

class _TestAppState extends State<TestApp> {
  late String token;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

  }



  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        return EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          fallbackLocale: Locale(context.read<AppBloc>().currentLanguage),
          startLocale: Locale(context.read<AppBloc>().currentLanguage),
          saveLocale: true,
          path: 'assets/i18n',
          child: Builder(
              builder: (context) {
                return ScreenUtilInit(
                  designSize: const Size(375, 812),
                  minTextAdapt: true,
                  child: MaterialApp.router(

                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: context.supportedLocales,
                    locale: context.locale,
                    title: 'test',
                    theme: CustomTheme.lightTheme,
                    darkTheme: CustomTheme.darkTheme,
                    themeMode: ThemeMode.light,
                    debugShowCheckedModeBanner: false,
                    routerConfig: AppRouter.router,
                  ),
                );
              }
          ),
        );
      },
    );
  }
}