import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smartbill_app/core/constants/app_constants.dart';

abstract interface class TokenStorage {
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String userId,
  });

  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<String?> getOwnerUserId();
  Future<void> clearTokens();
}

class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  final FlutterSecureStorage _storage;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String userId,
  }) async {
    await _storage.write(key: AppConstants.keyAccessToken, value: accessToken);
    await _storage.write(
      key: AppConstants.keyRefreshToken,
      value: refreshToken,
    );
    await _storage.write(key: AppConstants.keyOwnerUserId, value: userId);
  }

  @override
  Future<String?> getAccessToken() =>
      _storage.read(key: AppConstants.keyAccessToken);

  @override
  Future<String?> getRefreshToken() =>
      _storage.read(key: AppConstants.keyRefreshToken);

  @override
  Future<String?> getOwnerUserId() =>
      _storage.read(key: AppConstants.keyOwnerUserId);

  @override
  Future<void> clearTokens() async {
    await _storage.delete(key: AppConstants.keyAccessToken);
    await _storage.delete(key: AppConstants.keyRefreshToken);
    await _storage.delete(key: AppConstants.keyOwnerUserId);
  }
}

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return SecureTokenStorage();
});
