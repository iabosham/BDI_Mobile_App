import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../domain/entities/auth_credentials.dart';
import '../models/user_model.dart';
import '../models/auth_token_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(AuthCredentials credentials);
  Future<UserModel> loginWithGoogle(String token);
  Future<UserModel> loginWithApple(String token);
  Future<UserModel> register(RegisterCredentials credentials);
  Future<void> logout();
  Future<UserModel> getCurrentUser();
  Future<void> forgotPassword(String email);
  Future<void> resetPassword(String token, String newPassword);
  Future<void> verifyEmail(String token);
  Future<void> resendEmailVerification();
  Future<UserModel> updateProfile(Map<String, dynamic> data);
  Future<void> changePassword(String currentPassword, String newPassword);
  Future<void> deleteAccount();
  Future<AuthTokenModel> refreshToken(String refreshToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<UserModel> login(AuthCredentials credentials) async {
    final response = await apiClient.post<Map<String, dynamic>>(
      '/auth/login',
      data: {
        'email': credentials.email,
        'password': credentials.password,
      },
    );

    return UserModel.fromJson(response.data!['user']);
  }

  @override
  Future<UserModel> loginWithGoogle(String token) async {
    final response = await apiClient.post<Map<String, dynamic>>(
      '/auth/google',
      data: {'token': token},
    );

    return UserModel.fromJson(response.data!['user']);
  }

  @override
  Future<UserModel> loginWithApple(String token) async {
    final response = await apiClient.post<Map<String, dynamic>>(
      '/auth/apple',
      data: {'token': token},
    );

    return UserModel.fromJson(response.data!['user']);
  }

  @override
  Future<UserModel> register(RegisterCredentials credentials) async {
    final response = await apiClient.post<Map<String, dynamic>>(
      '/auth/register',
      data: {
        'name': credentials.name,
        'email': credentials.email,
        'password': credentials.password,
        if (credentials.phone != null) 'phone': credentials.phone,
      },
    );

    return UserModel.fromJson(response.data!['user']);
  }

  @override
  Future<void> logout() async {
    await apiClient.post('/auth/logout');
  }

  @override
  Future<UserModel> getCurrentUser() async {
    final response = await apiClient.get<Map<String, dynamic>>('/auth/me');
    return UserModel.fromJson(response.data!);
  }

  @override
  Future<void> forgotPassword(String email) async {
    await apiClient.post('/auth/forgot-password', data: {'email': email});
  }

  @override
  Future<void> resetPassword(String token, String newPassword) async {
    await apiClient.post('/auth/reset-password', data: {
      'token': token,
      'password': newPassword,
    });
  }

  @override
  Future<void> verifyEmail(String token) async {
    await apiClient.post('/auth/verify-email', data: {'token': token});
  }

  @override
  Future<void> resendEmailVerification() async {
    await apiClient.post('/auth/resend-verification');
  }

  @override
  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    final response = await apiClient.put<Map<String, dynamic>>(
      '/auth/profile',
      data: data,
    );
    return UserModel.fromJson(response.data!);
  }

  @override
  Future<void> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    await apiClient.put('/auth/change-password', data: {
      'current_password': currentPassword,
      'new_password': newPassword,
    });
  }

  @override
  Future<void> deleteAccount() async {
    await apiClient.delete('/auth/account');
  }

  @override
  Future<AuthTokenModel> refreshToken(String refreshToken) async {
    final response = await apiClient.post<Map<String, dynamic>>(
      '/auth/refresh',
      data: {'refresh_token': refreshToken},
    );

    return AuthTokenModel.fromJson(response.data!);
  }
}