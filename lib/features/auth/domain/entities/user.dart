import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String? name;
  final String? phone;
  final String? avatar;
  final UserRole role;
  final bool isEmailVerified;
  final bool isPhoneVerified;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final UserSubscription? subscription;

  const User({
    required this.id,
    required this.email,
    this.name,
    this.phone,
    this.avatar,
    required this.role,
    required this.isEmailVerified,
    required this.isPhoneVerified,
    required this.createdAt,
    this.lastLoginAt,
    this.subscription,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        phone,
        avatar,
        role,
        isEmailVerified,
        isPhoneVerified,
        createdAt,
        lastLoginAt,
        subscription,
      ];

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? avatar,
    UserRole? role,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    UserSubscription? subscription,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      role: role ?? this.role,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      subscription: subscription ?? this.subscription,
    );
  }
}

enum UserRole {
  student,
  instructor,
  admin,
  guest,
}

class UserSubscription extends Equatable {
  final String id;
  final SubscriptionPlan plan;
  final SubscriptionStatus status;
  final DateTime startDate;
  final DateTime endDate;
  final bool autoRenew;

  const UserSubscription({
    required this.id,
    required this.plan,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.autoRenew,
  });

  bool get isActive =>
      status == SubscriptionStatus.active &&
      DateTime.now().isBefore(endDate);

  bool get isExpired => DateTime.now().isAfter(endDate);

  @override
  List<Object?> get props => [
        id,
        plan,
        status,
        startDate,
        endDate,
        autoRenew,
      ];
}

enum SubscriptionPlan {
  free,
  basic,
  premium,
  enterprise,
}

enum SubscriptionStatus {
  active,
  cancelled,
  expired,
  suspended,
}