import 'package:equatable/equatable.dart';

class AuthCredentials extends Equatable {
  final String email;
  final String password;

  const AuthCredentials({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

class RegisterCredentials extends Equatable {
  final String email;
  final String password;
  final String name;
  final String? phone;

  const RegisterCredentials({
    required this.email,
    required this.password,
    required this.name,
    this.phone,
  });

  @override
  List<Object?> get props => [email, password, name, phone];
}

class SocialAuthCredentials extends Equatable {
  final SocialProvider provider;
  final String token;
  final String? email;
  final String? name;
  final String? avatar;

  const SocialAuthCredentials({
    required this.provider,
    required this.token,
    this.email,
    this.name,
    this.avatar,
  });

  @override
  List<Object?> get props => [provider, token, email, name, avatar];
}

enum SocialProvider {
  google,
  apple,
  facebook,
}

class AuthToken extends Equatable {
  final String accessToken;
  final String refreshToken;
  final DateTime expiresAt;
  final String tokenType;

  const AuthToken({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
    this.tokenType = 'Bearer',
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  bool get isNearExpiry =>
      DateTime.now().add(const Duration(minutes: 5)).isAfter(expiresAt);

  @override
  List<Object?> get props => [accessToken, refreshToken, expiresAt, tokenType];
}