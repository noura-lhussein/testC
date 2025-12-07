
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/test_app.dart';

import '../core/di/dependency_injection.dart';

import '../core/helpers/database_helper_user.dart';

import 'core/networking/dio_factory.dart';
import 'core/networking/routing/app_router.dart';
import 'core/response/bloc/app_bloc.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

late String token;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
await EasyLocalization.ensureInitialized();
  await DioHelper.init();
  await setupGetIt();
 

  // To fix texts being hidden bug in flutter_screenutil in release mode.
  await ScreenUtil.ensureScreenSize();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<AppBloc>()..add(InitializeLanguageEvent()),
        ),

      ],
      child: TestApp( appRouter: AppRouter(),),
    ),
  );
}
