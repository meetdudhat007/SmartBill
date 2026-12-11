import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/features/business_profile/data/business_repository.dart';
import 'package:smartbill_app/features/business_profile/domain/business_profile.dart';

class BusinessState extends Equatable {
  const BusinessState({
    this.profile,
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
  });

  final BusinessProfile? profile;
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;

  bool get hasProfile => profile != null;

  BusinessState copyWith({
    BusinessProfile? profile,
    bool clearProfile = false,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
  }) {
    return BusinessState(
      profile: clearProfile ? null : (profile ?? this.profile),
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [profile, isLoading, isSaving, errorMessage];
}

final businessControllerProvider =
    StateNotifierProvider<BusinessController, BusinessState>((ref) {
  return BusinessController(ref.watch(businessRepositoryProvider));
});

class BusinessController extends StateNotifier<BusinessState> {
  BusinessController(this._repository) : super(const BusinessState());

  final BusinessRepository _repository;

  Future<void> loadBusinessProfile({bool syncFromServer = true}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final profile =
          await _repository.loadProfile(syncFromServer: syncFromServer);
      state = BusinessState(profile: profile, isLoading: false);
    } on AppException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load business profile: $e',
      );
    }
  }

  Future<bool> saveBusinessProfile({
    required String ownerId,
    required String businessName,
    String? legalName,
    required String ownerName,
    required String phone,
    String? alternatePhone,
    required String email,
    String? businessType,
    String? description,
    String? logoPath,
    required String address,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? stateName,
    String? pinCode,
    String country = 'India',
    bool isGstRegistered = false,
    String? gstin,
    String? gstRegistrationType,
    String? bankName,
    String? bankAccountHolder,
    String? bankAccountNumber,
    String? bankIfscCode,
    String? bankBranchName,
    String? upiId,
    String? upiDisplayName,
    String? invoiceFooterText,
    String? signaturePath,
    String? additionalNotes,
  }) async {
    state = state.copyWith(isSaving: true, clearError: true);
    try {
      final saved = await _repository.saveProfile(
        ownerId: ownerId,
        businessName: businessName,
        legalName: legalName,
        ownerName: ownerName,
        phone: phone,
        alternatePhone: alternatePhone,
        email: email,
        businessType: businessType,
        description: description,
        logoPath: logoPath,
        address: address,
        addressLine1: addressLine1,
        addressLine2: addressLine2,
        city: city,
        state: stateName,
        pinCode: pinCode,
        country: country,
        isGstRegistered: isGstRegistered,
        gstin: gstin,
        gstRegistrationType: gstRegistrationType,
        bankName: bankName,
        bankAccountHolder: bankAccountHolder,
        bankAccountNumber: bankAccountNumber,
        bankIfscCode: bankIfscCode,
        bankBranchName: bankBranchName,
        upiId: upiId,
        upiDisplayName: upiDisplayName,
        invoiceFooterText: invoiceFooterText,
        signaturePath: signaturePath,
        additionalNotes: additionalNotes,
      );
      state = BusinessState(profile: saved, isSaving: false);
      return true;
    } on AppException catch (e) {
      state = state.copyWith(isSaving: false, errorMessage: e.message);
      return false;
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'Unable to save business profile: $e',
      );
      return false;
    }
  }

  Future<void> clearLocal() async {
    await _repository.clearLocal();
    state = const BusinessState();
  }
}
