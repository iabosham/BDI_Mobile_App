import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/user_model.dart';
import '../models/auth_token_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel?> getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clearUserCache();
  Future<AuthTokenModel?> getAuthToken();
  Future<void> saveAuthToken(AuthTokenModel token);
  Future<void> clearAuthToken();
  Future<bool> isLoggedIn();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;
  final FlutterSecureStorage secureStorage;

  static const String cachedUserKey = 'cached_user';
  static const String authTokenKey = 'auth_token';
  static const String isLoggedInKey = 'is_logged_in';

  AuthLocalDataSourceImpl({
    required this.sharedPreferences,
    required this.secureStorage,
  });

  @override
  Future<UserModel?> getCachedUser() async {
    final jsonString = sharedPreferences.getString(cachedUserKey);
    if (jsonString != null) {
      return UserModel.fromJson(json.decode(jsonString));
    }
    return null;
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    await sharedPreferences.setString(
      cachedUserKey,
      json.encode(user.toJson()),
    );
    await sharedPreferences.setBool(isLoggedInKey, true);
  }

  @override
  Future<void> clearUserCache() async {
    await sharedPreferences.remove(cachedUserKey);
    await sharedPreferences.setBool(isLoggedInKey, false);
  }

  @override
  Future<AuthTokenModel?> getAuthToken() async {
    final tokenString = await secureStorage.read(key: authTokenKey);
    if (tokenString != null) {
      return AuthTokenModel.fromJson(json.decode(tokenString));
    }
    return null;
  }

  @override
  Future<void> saveAuthToken(AuthTokenModel token) async {
    await secureStorage.write(
      key: authTokenKey,
      value: json.encode(token.toJson()),
    );
  }

  @override
  Future<void> clearAuthToken() async {
    await secureStorage.delete(key: authTokenKey);
  }

  @override
  Future<bool> isLoggedIn() async {
    return sharedPreferences.getBool(isLoggedInKey) ?? false;
  }
}