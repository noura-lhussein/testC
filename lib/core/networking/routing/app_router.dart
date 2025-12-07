import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled/core/di/dependency_injection.dart';
import 'package:untitled/core/networking/routing/routes.dart';
import 'package:untitled/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:untitled/features/auth/presentation/pages/thankyou_screen.dart';

import '../../../features/auth/presentation/pages/company_screen.dart';
import '../../../features/auth/presentation/pages/signin_screen.dart';
import '../../../features/auth/presentation/pages/signup_screen.dart'
    hide SigninScreen;
import '../../../main.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: Routes.signInScreen,

    // Error fallback
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Route not found: ${state.uri}'))),

    routes: <RouteBase>[
      GoRoute(
        name: Routes.signInScreen,
        path: Routes.signInScreen,
        builder: (BuildContext context, GoRouterState state) {
          // توفير AuthBloc لشاشة SigninScreen للقيام بالتحقق الأولي
          return BlocProvider.value(
            value: getIt<AuthBloc>(),
            child: const SigninScreen(),
          );
        },
      ),
      GoRoute(
        name: Routes.signUpScreen,
        path: Routes.signUpScreen,
        builder: (BuildContext context, GoRouterState state) {
          // 1. استلام البيانات (الإيميل) من الـ state.extra
          final Map<String, dynamic> extra =
              state.extra as Map<String, dynamic>;
          final String email = extra['email'] as String;

          return BlocProvider.value(
            value: getIt<AuthBloc>(),
            // 2. تمرير الإيميل إلى SignupScreen
            child: SignupScreen(email: email),
          );
        },
      ),
      GoRoute(
        name: Routes.companyDetailsScreen,
        path: Routes.companyDetailsScreen,
        builder: (BuildContext context, GoRouterState state) {
          // 1. استلام البيانات (الإيميل وكلمة المرور) من الـ state.extra
          final Map<String, dynamic> extra =
              state.extra as Map<String, dynamic>;
          final String email = extra['email'] as String;
          final String password = extra['password'] as String;

          return BlocProvider.value(
            value: getIt<AuthBloc>(),
            // 2. تمرير الإيميل وكلمة المرور إلى CompanyDetailsScreen
            child: CompanyDetailsScreen(email: email, password: password),
          );
        },
      ),
      GoRoute(
        name: Routes.thankYouScreen,
        path: Routes.thankYouScreen,
        builder: (BuildContext context, GoRouterState state) {
          return const ThankYouScreen();
        },
      ),
    ],
  );
}
