import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/router/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'data/services/auth_service.dart';
import 'features/auth/bloc/auth_bloc.dart';

class IssueDeskApp extends StatefulWidget {
  const IssueDeskApp({super.key});

  @override
  State<IssueDeskApp> createState() => _IssueDeskAppState();
}

class _IssueDeskAppState extends State<IssueDeskApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(sl<AuthService>())..add(const AuthStarted()),
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (prev, curr) =>
        prev.status != curr.status &&
            (curr.status == AuthStatus.authenticated ||
                curr.status == AuthStatus.unauthenticated),
        listener: (_, state) {
          final route = state.status == AuthStatus.authenticated
              ? AppRoutes.userDetails
              : AppRoutes.login;
          // Clears the stack: back can never return to a gated screen.
          _navigatorKey.currentState
              ?.pushNamedAndRemoveUntil(route, (_) => false);
        },
        child: MaterialApp(
          navigatorKey: _navigatorKey,
          title: 'IssueDesk',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          initialRoute: AppRoutes.login,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      ),
    );
  }
}