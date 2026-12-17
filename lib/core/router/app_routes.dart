import 'package:flutter/material.dart';
import '../../features/auth/view/login_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const login = '/';
  static const userDetails = '/user-details';
  static const bugDescription = '/bug-description';
  static const mediaCollection = '/media-collection';
  static const thankYou = '/thank-you';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    // Placeholders: each is swapped for the real screen as we build it.
    final Widget page = switch (settings.name) {
      login => const LoginScreen(),
      userDetails => const _Placeholder('User Details'),
      bugDescription => const _Placeholder('Bug Description'),
      mediaCollection => const _Placeholder('Media Collection'),
      thankYou => const _Placeholder('Thank You'),
      _ => const _Placeholder('Not found'),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder(this.title);
  final String title;

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text(title)));
}