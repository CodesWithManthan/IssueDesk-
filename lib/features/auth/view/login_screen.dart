import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../bloc/auth_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listenWhen: (_, s) => s.status == AuthStatus.failure,
          listener: (context, state) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.message ?? '')));
          },
          builder: (context, state) {
            // Waiting for Firebase to restore a previous session.
            if (state.status == AuthStatus.unknown ||
                state.status == AuthStatus.authenticated) {
              return const Center(child: CircularProgressIndicator());
            }

            final loading = state.status == AuthStatus.loading;

            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: AppDurations.normal * 2,
              curve: Curves.easeOutCubic,
              builder: (_, t, child) => Opacity(
                opacity: t,
                child: Transform.translate(
                  offset: Offset(0, (1 - t) * 16),
                  child: child,
                ),
              ),
              child: Padding(
                padding: AppSpacing.screen,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(flex: 2),
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: const Icon(
                        Icons.bug_report_outlined,
                        color: AppColors.primary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('IssueDesk', style: text.headlineMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Sign in with the device owner\'s Google account to start collecting feedback and bug reports.',
                      style: text.bodyMedium,
                    ),
                    const Spacer(flex: 3),
                    AnimatedSwitcher(
                      duration: AppDurations.fast,
                      child: loading
                          ? const SizedBox(
                        key: ValueKey('loading'),
                        height: 52,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                          : FilledButton.icon(
                        key: const ValueKey('button'),
                        onPressed: () => context
                            .read<AuthBloc>()
                            .add(const AuthSignInRequested()),
                        icon: const Icon(Icons.login),
                        label: const Text('Continue with Google'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}