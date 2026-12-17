part of 'auth_bloc.dart';

enum AuthStatus { unknown, loading, authenticated, unauthenticated, failure }

class AuthState extends Equatable {
  const AuthState._(this.status, {this.email, this.message});

  const AuthState.unknown() : this._(AuthStatus.unknown);
  const AuthState.loading() : this._(AuthStatus.loading);
  const AuthState.unauthenticated() : this._(AuthStatus.unauthenticated);
  const AuthState.authenticated(String email)
      : this._(AuthStatus.authenticated, email: email);
  const AuthState.failure(String message)
      : this._(AuthStatus.failure, message: message);

  final AuthStatus status;
  final String? email; // device owner, used later when saving issues
  final String? message;

  @override
  List<Object?> get props => [status, email, message];
}