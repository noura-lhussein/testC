import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled/core/di/dependency_injection.dart';
import 'package:untitled/core/networking/routing/routes.dart';
import 'package:untitled/features/auth/presentation/bloc/auth_bloc.dart';
import '../../../features/auth/presentation/pages/signin_screen.dart';
import '../../../features/auth/presentation/pages/splash_screen.dart';
import '../../../main.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: Routes.splashScreen,

    // Error fallback
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Route not found: ${state.uri}'))),

    routes: <RouteBase>[
      GoRoute(
        name: Routes.signInScreen,
        path: Routes.signInScreen,
        builder: (BuildContext context, GoRouterState state) {
            return BlocProvider.value(
            value: getIt<AuthBloc>(),
            child: const SigninScreen(),
          );
        },
      ),
      GoRoute(
        name: Routes.splashScreen,
        path: Routes.splashScreen,
        builder: (BuildContext context, GoRouterState state) {
        
          return const SplashScreen();
        },
      ),
    ],
  );
}
