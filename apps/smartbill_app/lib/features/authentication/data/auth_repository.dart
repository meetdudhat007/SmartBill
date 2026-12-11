import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/core/services/device_identity_service.dart';
import 'package:smartbill_app/core/storage/secure_storage_service.dart';
import 'package:smartbill_app/features/authentication/domain/auth_models.dart';

class AuthSessionResult {
  const AuthSessionResult({
    required this.user,
    required this.isOfflineMode,
  });

  final OwnerUser user;
  final bool isOfflineMode;
}

class AuthRepository {
  AuthRepository({
    required ApiClient apiClient,
    required AppDatabase database,
    required TokenStorage tokenStorage,
    required DeviceIdentityService deviceIdentityService,
  })  : _apiClient = apiClient,
        _database = database,
        _tokenStorage = tokenStorage,
        _deviceIdentityService = deviceIdentityService;

  final ApiClient _apiClient;
  final AppDatabase _database;
  final TokenStorage _tokenStorage;
  final DeviceIdentityService _deviceIdentityService;

  Future<OwnerUser> register({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    final device = await _deviceIdentityService.getOrCreateIdentity();
    final response = await _apiClient.post<Map<String, dynamic>>(
      '/api/v1/auth/register',
      data: {
        'email': email.trim().toLowerCase(),
        'password': password,
        'full_name': fullName.trim(),
        if (phone != null && phone.trim().isNotEmpty) 'phone': phone.trim(),
        'device': device.toApiJson(),
      },
    );
    return _persistTokenResponse(response.data!);
  }

  Future<OwnerUser> login({
    required String email,
    required String password,
  }) async {
    final device = await _deviceIdentityService.getOrCreateIdentity();
    final response = await _apiClient.post<Map<String, dynamic>>(
      '/api/v1/auth/login',
      data: {
        'email': email.trim().toLowerCase(),
        'password': password,
        'device': device.toApiJson(),
      },
    );
    return _persistTokenResponse(response.data!);
  }

  Future<AuthSessionResult?> restoreSession() async {
    final accessToken = await _tokenStorage.getAccessToken();
    final refreshToken = await _tokenStorage.getRefreshToken();
    final localSession = await _database.getAuthSession();

    if (accessToken == null || accessToken.isEmpty) {
      if (refreshToken == null || refreshToken.isEmpty) {
        return null;
      }
    }

    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        '/api/v1/auth/me',
      );
      final user = OwnerUser.fromJson(response.data!);
      await _saveLocalSession(user);
      return AuthSessionResult(user: user, isOfflineMode: false);
    } on UnauthorizedException {
      if (refreshToken == null || refreshToken.isEmpty) {
        await clearLocalSession();
        return null;
      }
      try {
        final refreshRes = await _apiClient.post<Map<String, dynamic>>(
          '/api/v1/auth/refresh',
          data: {'refresh_token': refreshToken},
        );
        final user = await _persistTokenResponse(refreshRes.data!);
        return AuthSessionResult(user: user, isOfflineMode: false);
      } on NetworkException {
        if (localSession != null) {
          return AuthSessionResult(
            user: _fromLocalRow(localSession),
            isOfflineMode: true,
          );
        }
        return null;
      } on AppException {
        await clearLocalSession();
        return null;
      }
    } on NetworkException {
      if (localSession != null) {
        return AuthSessionResult(
          user: _fromLocalRow(localSession),
          isOfflineMode: true,
        );
      }
      return null;
    }
  }

  Future<void> logout() async {
    final refreshToken = await _tokenStorage.getRefreshToken();
    try {
      await _apiClient.post<Map<String, dynamic>>(
        '/api/v1/auth/logout',
        data: {
          if (refreshToken != null) 'refresh_token': refreshToken,
          'revoke_all_devices': false,
        },
      );
    } on AppException {
      // Always clear local session even if backend is offline or token expired.
    } finally {
      await clearLocalSession();
    }
  }

  Future<void> clearLocalSession() async {
    await _tokenStorage.clearTokens();
    await _database.clearAuthSession();
  }

  Future<OwnerUser> _persistTokenResponse(Map<String, dynamic> data) async {
    final accessToken = data['access_token'] as String;
    final refreshToken = data['refresh_token'] as String;
    final user = OwnerUser.fromJson(data['user'] as Map<String, dynamic>);

    await _tokenStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
      userId: user.id,
    );
    await _saveLocalSession(user);
    return user;
  }

  Future<void> _saveLocalSession(OwnerUser user) async {
    await _database.saveAuthSession(
      LocalAuthSessionsCompanion.insert(
        userId: user.id,
        email: user.email,
        fullName: user.fullName,
        phone: Value(user.phone),
        hasBusinessProfile: Value(user.hasBusinessProfile),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  static OwnerUser _fromLocalRow(LocalAuthSession row) {
    return OwnerUser(
      id: row.userId,
      email: row.email,
      fullName: row.fullName,
      phone: row.phone,
      hasBusinessProfile: row.hasBusinessProfile,
    );
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    apiClient: ref.watch(apiClientProvider),
    database: ref.watch(appDatabaseProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
    deviceIdentityService: ref.watch(deviceIdentityServiceProvider),
  );
});
