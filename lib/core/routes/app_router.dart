import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:finance_frontend/ui/login/login_view.dart';
import 'package:finance_frontend/ui/dashboard/dashboard_view.dart';
import 'package:finance_frontend/core/routes/go_router_navigator_impl.dart';
import 'package:finance_frontend/domain/repositories/i_auth_repository.dart';

class AppRouter {
  final IAuthRepository authRepository;

  AppRouter({required this.authRepository});

  final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  GoRouter get router {
    final navigatorImpl = GoRouterNavigatorImpl(_rootNavigatorKey);

    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/login',
      redirect: (context, state) async {
        final session = await authRepository.fetchSession();
        final inLogin = state.matchedLocation == '/login';
        
        if (session == null && !inLogin) return '/login';
        if (session != null && inLogin) return '/dashboard';
        
        return null;
      },
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => LoginView(navigator: navigatorImpl),
        ),
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => DashboardView(navigator: navigatorImpl),
        ),
      ],
    );
  }
}
