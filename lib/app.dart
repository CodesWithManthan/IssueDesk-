import 'package:flutter/material.dart';
import 'core/router/app_routes.dart';
import 'core/theme/app_theme.dart';

class IssueDeskApp extends StatelessWidget {
  const IssueDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IssueDesk',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.login,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}