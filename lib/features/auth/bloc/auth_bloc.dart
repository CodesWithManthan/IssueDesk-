import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/result.dart';
import '../../../data/services/auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._auth) : super(const AuthState.unknown()) {
    on<AuthStarted>(_onStarted);
    on<AuthSignInRequested>(_onSignIn);
    on<AuthSignOutRequested>((_, _) => _auth.signOut());
  }

  final AuthService _auth;

  /// Firebase's auth stream is the single source of truth for login state.
  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) {
    return emit.forEach(
      _auth.authStateChanges,
      onData: (user) => user == null
          ? const AuthState.unauthenticated()
          : AuthState.authenticated(user.email ?? user.uid),
    );
  }

  Future<void> _onSignIn(
      AuthSignInRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(const AuthState.loading());
    final result = await _auth.signInWithGoogle();
    // On success the auth stream emits `authenticated`; only handle failure.
    if (result case Err(:final failure)) {
      emit(AuthState.failure(failure.message));
    }
  }
}