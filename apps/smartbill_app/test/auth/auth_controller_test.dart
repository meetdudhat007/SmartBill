import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/core/services/device_identity_service.dart';
import 'package:smartbill_app/core/storage/secure_storage_service.dart';
import 'package:smartbill_app/features/authentication/data/auth_repository.dart';
import 'package:smartbill_app/features/authentication/domain/auth_models.dart';
import 'package:smartbill_app/features/authentication/presentation/auth_controller.dart';

class InMemoryTokenStorage implements TokenStorage {
  String? _access;
  String? _refresh;
  String? _userId;

  @override
  Future<void> clearTokens() async {
    _access = null;
    _refresh = null;
    _userId = null;
  }

  @override
  Future<String?> getAccessToken() async => _access;

  @override
  Future<String?> getOwnerUserId() async => _userId;

  @override
  Future<String?> getRefreshToken() async => _refresh;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String userId,
  }) async {
    _access = accessToken;
    _refresh = refreshToken;
    _userId = userId;
  }
}

class FakeApiClient extends ApiClient {
  FakeApiClient({
    required super.config,
    required super.tokenStorage,
  });

  bool simulateOffline = false;
  bool simulateInvalidCredentials = false;

  @override
  Future<Response<T>> post<T>(String path, {Object? data}) async {
    if (simulateOffline) {
      throw const NetworkException('Offline', isOffline: true);
    }
    if (path == '/api/v1/auth/login') {
      if (simulateInvalidCredentials) {
        throw const UnauthorizedException('Invalid email or password.');
      }
      return Response<T>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: {
          'access_token': 'access-123',
          'refresh_token': 'refresh-123',
          'token_type': 'bearer',
          'expires_in': 1800,
          'user': {
            'id': 'owner-uuid-1',
            'email': 'owner@example.com',
            'full_name': 'Ramesh Patel',
            'phone': '+919876543210',
            'has_business_profile': false,
          },
        } as T,
      );
    }
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: {'message': 'ok'} as T,
    );
  }

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    if (simulateOffline) {
      throw const NetworkException('Offline', isOffline: true);
    }
    if (path == '/api/v1/business' || path == '/api/v1/business/profile') {
      return Response<T>(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: {
          'id': 'biz-uuid-1',
          'owner_id': 'owner-uuid-1',
          'business_name': 'Patel Electronics',
          'legal_name': null,
          'owner_name': 'Ramesh Patel',
          'phone': '+919876543210',
          'alternate_phone': null,
          'email': 'billing@example.com',
          'business_type': 'Retail',
          'description': null,
          'logo_path': null,
          'address': '12 MG Road',
          'address_line_1': '12 MG Road',
          'address_line_2': null,
          'city': 'Ahmedabad',
          'state': 'Gujarat',
          'pin_code': '380001',
          'country': 'India',
          'is_gst_registered': false,
          'gstin': null,
          'gst_registration_type': null,
          'bank_name': null,
          'bank_account_holder': null,
          'bank_account_number': null,
          'bank_ifsc_code': null,
          'bank_branch_name': null,
          'upi_id': null,
          'upi_display_name': null,
          'invoice_footer_text': null,
          'signature_path': null,
          'additional_notes': null,
          'created_at': '2026-12-11T05:00:00Z',
          'updated_at': '2026-12-11T05:00:00Z',
        } as T,
      );
    }
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: {
        'id': 'owner-uuid-1',
        'email': 'owner@example.com',
        'full_name': 'Ramesh Patel',
        'phone': '+919876543210',
        'has_business_profile': true,
      } as T,
    );
  }
}

void main() {
  const config = AppConfig(
    environment: AppEnvironment.development,
    apiBaseUrl: 'http://localhost:8000',
    appVersion: '0.1.0',
    enableDebugLogging: false,
  );

  test('auth controller handles login, offline session restore, and logout',
      () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final tokenStorage = InMemoryTokenStorage();
    final apiClient = FakeApiClient(config: config, tokenStorage: tokenStorage);
    final repo = AuthRepository(
      apiClient: apiClient,
      database: db,
      tokenStorage: tokenStorage,
      deviceIdentityService: DeviceIdentityService(db, config),
    );
    final controller = AuthController(repo);

    // Unauthenticated initially when no tokens exist
    await controller.checkSession();
    expect(controller.state.status, AuthStatus.unauthenticated);

    // Login succeeds and stores tokens + local session
    final ok = await controller.login(
      email: 'owner@example.com',
      password: 'Password123',
    );
    expect(ok, isTrue);
    expect(controller.state.isAuthenticated, isTrue);
    expect(await tokenStorage.getAccessToken(), 'access-123');

    // Offline session restoration keeps owner authenticated locally
    apiClient.simulateOffline = true;
    await controller.checkSession();
    expect(controller.state.isAuthenticated, isTrue);
    expect(controller.state.isOfflineMode, isTrue);

    // Logout clears tokens and local session even offline
    await controller.logout();
    expect(controller.state.status, AuthStatus.unauthenticated);
    expect(await tokenStorage.getAccessToken(), isNull);
    expect(await db.getAuthSession(), isNull);
  });
}
