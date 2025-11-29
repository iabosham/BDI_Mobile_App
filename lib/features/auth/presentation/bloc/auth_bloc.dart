import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/auth_credentials.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/register.dart';
import '../../domain/usecases/check_auth_status.dart';
import '../../../../core/error/failure.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Login login;
  final Logout logout;
  final Register register;
  final CheckAuthStatus checkAuthStatus;

  AuthBloc({
    required this.login,
    required this.logout,
    required this.register,
    required this.checkAuthStatus,
  }) : super(const AuthInitial()) {
    on<AuthStarted>(_onAuthStarted);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthGoogleLoginRequested>(_onAuthGoogleLoginRequested);
    on<AuthAppleLoginRequested>(_onAuthAppleLoginRequested);
    on<AuthRegisterRequested>(_onAuthRegisterRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthForgotPasswordRequested>(_onAuthForgotPasswordRequested);
    on<AuthResetPasswordRequested>(_onAuthResetPasswordRequested);
    on<AuthVerifyEmailRequested>(_onAuthVerifyEmailRequested);
    on<AuthResendVerificationRequested>(_onAuthResendVerificationRequested);
    on<AuthUpdateProfileRequested>(_onAuthUpdateProfileRequested);
    on<AuthChangePasswordRequested>(_onAuthChangePasswordRequested);
    on<AuthDeleteAccountRequested>(_onAuthDeleteAccountRequested);
    on<AuthTokenRefreshRequested>(_onAuthTokenRefreshRequested);
  }

  Future<void> _onAuthStarted(
    AuthStarted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await checkAuthStatus.call();

    result.fold(
      (failure) => emit(const AuthUnauthenticated()),
      (user) {
        if (user != null) {
          emit(AuthAuthenticated(user: user));
        } else {
          emit(const AuthUnauthenticated());
        }
      },
    );
  }

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final credentials = AuthCredentials(
      email: event.email,
      password: event.password,
    );

    final result = await login.call(LoginParams(credentials: credentials));

    result.fold(
      (failure) => emit(AuthError(failure: failure)),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> _onAuthGoogleLoginRequested(
    AuthGoogleLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ Google Sign In هنا
    // final result = await googleSignIn();
    // result.fold(...);

    emit(const AuthError(
      failure: GeneralFailure(
        message: 'Google Sign In غير مُطبق بعد',
        code: 'NOT_IMPLEMENTED',
      ),
    ));
  }

  Future<void> _onAuthAppleLoginRequested(
    AuthAppleLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ Apple Sign In هنا
    // final result = await appleSignIn();
    // result.fold(...);

    emit(const AuthError(
      failure: GeneralFailure(
        message: 'Apple Sign In غير مُطبق بعد',
        code: 'NOT_IMPLEMENTED',
      ),
    ));
  }

  Future<void> _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final credentials = RegisterCredentials(
      name: event.name,
      email: event.email,
      password: event.password,
      phone: event.phone,
    );

    final result = await register.call(RegisterParams(credentials: credentials));

    result.fold(
      (failure) => emit(AuthError(failure: failure)),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    final result = await logout.call();

    result.fold(
      (failure) => emit(AuthError(failure: failure)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  Future<void> _onAuthForgotPasswordRequested(
    AuthForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ forgot password use case هنا
    // final result = await forgotPassword.call(event.email);

    emit(AuthPasswordResetSent(email: event.email));
  }

  Future<void> _onAuthResetPasswordRequested(
    AuthResetPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ reset password use case هنا
    // final result = await resetPassword.call(event.token, event.newPassword);

    emit(const AuthSuccess(
      message: 'تم إعادة تعيين كلمة المرور بنجاح',
      type: AuthSuccessType.passwordReset,
    ));
  }

  Future<void> _onAuthVerifyEmailRequested(
    AuthVerifyEmailRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ verify email use case هنا
    // final result = await verifyEmail.call(event.token);

    emit(const AuthSuccess(
      message: 'تم التحقق من البريد الإلكتروني بنجاح',
      type: AuthSuccessType.emailVerification,
    ));
  }

  Future<void> _onAuthResendVerificationRequested(
    AuthResendVerificationRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ resend verification use case هنا
    // final result = await resendVerification.call();

    emit(const AuthEmailVerificationSent(email: 'user@example.com'));
  }

  Future<void> _onAuthUpdateProfileRequested(
    AuthUpdateProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (state is! AuthAuthenticated) return;

    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ update profile use case هنا
    // final result = await updateProfile.call(...);

    final currentUser = (state as AuthAuthenticated).user;
    emit(AuthAuthenticated(user: currentUser));
  }

  Future<void> _onAuthChangePasswordRequested(
    AuthChangePasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ change password use case هنا
    // final result = await changePassword.call(event.currentPassword, event.newPassword);

    emit(const AuthSuccess(
      message: 'تم تغيير كلمة المرور بنجاح',
      type: AuthSuccessType.passwordChange,
    ));
  }

  Future<void> _onAuthDeleteAccountRequested(
    AuthDeleteAccountRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    // في التطبيق الحقيقي، يجب تنفيذ delete account use case هنا
    // final result = await deleteAccount.call();

    emit(const AuthUnauthenticated());
  }

  Future<void> _onAuthTokenRefreshRequested(
    AuthTokenRefreshRequested event,
    Emitter<AuthState> emit,
  ) async {
    // في التطبيق الحقيقي، يجب تنفيذ refresh token use case هنا
    // final result = await refreshToken.call();
  }
}