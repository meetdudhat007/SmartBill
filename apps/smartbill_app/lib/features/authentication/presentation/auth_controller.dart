import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/features/authentication/data/auth_repository.dart';
import 'package:smartbill_app/features/authentication/domain/auth_models.dart';

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  return AuthController(ref.watch(authRepositoryProvider));
});

class AuthController extends StateNotifier<AuthState> {
  AuthController(this._repository) : super(const AuthState.initializing());

  final AuthRepository _repository;

  Future<void> checkSession() async {
    state = const AuthState.initializing();
    try {
      final restored = await _repository.restoreSession();
      if (restored == null) {
        state = const AuthState(status: AuthStatus.unauthenticated);
      } else {
        state = AuthState(
          status: AuthStatus.authenticated,
          user: restored.user,
          isOfflineMode: restored.isOfflineMode,
        );
      }
    } catch (error) {
      state = AuthState(
        status: AuthStatus.error,
        errorMessage: error.toString(),
      );
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final user = await _repository.login(email: email, password: password);
      state = AuthState(
        status: AuthStatus.authenticated,
        user: user,
        isOfflineMode: false,
      );
      return true;
    } on AppException catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: e.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: 'Unable to sign in: $e',
      );
      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final user = await _repository.register(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
      );
      state = AuthState(
        status: AuthStatus.authenticated,
        user: user,
        isOfflineMode: false,
      );
      return true;
    } on AppException catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: e.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        isSubmitting: false,
        errorMessage: 'Unable to create account: $e',
      );
      return false;
    }
  }

  void markBusinessConfigured() {
    final currentUser = state.user;
    if (currentUser != null && !currentUser.hasBusinessProfile) {
      state = state.copyWith(
        user: currentUser.copyWith(hasBusinessProfile: true),
      );
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    await _repository.logout();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}
