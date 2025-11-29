import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final User user;

  const AuthAuthenticated({required this.user});

  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  final Failure failure;
  final String? previousScreen;

  const AuthError({
    required this.failure,
    this.previousScreen,
  });

  @override
  List<Object?> get props => [failure, previousScreen];
}

class AuthSuccess extends AuthState {
  final String message;
  final AuthSuccessType type;

  const AuthSuccess({
    required this.message,
    required this.type,
  });

  @override
  List<Object?> get props => [message, type];
}

class AuthEmailVerificationSent extends AuthState {
  final String email;

  const AuthEmailVerificationSent({required this.email});

  @override
  List<Object?> get props => [email];
}

class AuthPasswordResetSent extends AuthState {
  final String email;

  const AuthPasswordResetSent({required this.email});

  @override
  List<Object?> get props => [email];
}

enum AuthSuccessType {
  login,
  register,
  logout,
  profileUpdate,
  passwordChange,
  emailVerification,
  passwordReset,
  accountDeletion,
}