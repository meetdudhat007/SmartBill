import 'package:equatable/equatable.dart';

class OwnerUser extends Equatable {
  const OwnerUser({
    required this.id,
    required this.email,
    required this.fullName,
    this.phone,
    required this.hasBusinessProfile,
  });

  final String id;
  final String email;
  final String fullName;
  final String? phone;
  final bool hasBusinessProfile;

  factory OwnerUser.fromJson(Map<String, dynamic> json) {
    return OwnerUser(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      phone: json['phone'] as String?,
      hasBusinessProfile: (json['has_business_profile'] as bool?) ?? false,
    );
  }

  OwnerUser copyWith({
    String? id,
    String? email,
    String? fullName,
    String? phone,
    bool? hasBusinessProfile,
  }) {
    return OwnerUser(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      hasBusinessProfile: hasBusinessProfile ?? this.hasBusinessProfile,
    );
  }

  @override
  List<Object?> get props => [id, email, fullName, phone, hasBusinessProfile];
}

enum AuthStatus {
  initializing,
  unauthenticated,
  authenticated,
  error,
}

class AuthState extends Equatable {
  const AuthState({
    required this.status,
    this.user,
    this.isSubmitting = false,
    this.isOfflineMode = false,
    this.errorMessage,
  });

  const AuthState.initializing()
      : status = AuthStatus.initializing,
        user = null,
        isSubmitting = false,
        isOfflineMode = false,
        errorMessage = null;

  final AuthStatus status;
  final OwnerUser? user;
  final bool isSubmitting;
  final bool isOfflineMode;
  final String? errorMessage;

  bool get isAuthenticated => status == AuthStatus.authenticated && user != null;

  AuthState copyWith({
    AuthStatus? status,
    OwnerUser? user,
    bool clearUser = false,
    bool? isSubmitting,
    bool? isOfflineMode,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isOfflineMode: isOfflineMode ?? this.isOfflineMode,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        user,
        isSubmitting,
        isOfflineMode,
        errorMessage,
      ];
}
