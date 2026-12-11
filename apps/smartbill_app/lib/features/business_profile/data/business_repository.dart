import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/network/api_client.dart';
import 'package:smartbill_app/features/business_profile/domain/business_profile.dart';
import 'package:uuid/uuid.dart';

class BusinessRepository {
  BusinessRepository({
    required AppDatabase database,
    required ApiClient apiClient,
  })  : _database = database,
        _apiClient = apiClient;

  final AppDatabase _database;
  final ApiClient _apiClient;
  static const Uuid _uuid = Uuid();

  Future<BusinessProfile?> loadProfile({bool syncFromServer = true}) async {
    final localRow = await _database.getBusinessProfile();
    if (!syncFromServer) {
      return localRow == null ? null : _mapRow(localRow);
    }

    try {
      final response = await _apiClient
          .get<Map<String, dynamic>>('/api/v1/business/profile');
      final remoteProfile = BusinessProfile.fromJson(response.data!);
      await _saveLocally(remoteProfile);
      return remoteProfile;
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        return localRow == null ? null : _mapRow(localRow);
      }
      if (localRow != null) return _mapRow(localRow);
      rethrow;
    } on NetworkException {
      return localRow == null ? null : _mapRow(localRow);
    }
  }

  Future<BusinessProfile> saveProfile({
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
    String? state,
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
    final existing = await _database.getBusinessProfile();
    final now = DateTime.now().toUtc();

    final normalizedGstin = _cleanUpper(gstin);
    final resolvedGstRegistered =
        isGstRegistered || (normalizedGstin != null);

    final draft = BusinessProfile(
      id: existing?.id ?? _uuid.v4(),
      ownerId: ownerId,
      businessName: businessName.trim(),
      legalName: _clean(legalName),
      ownerName: ownerName.trim(),
      phone: phone.trim(),
      alternatePhone: _clean(alternatePhone),
      email: email.trim().toLowerCase(),
      businessType: _clean(businessType),
      description: _clean(description),
      logoPath: _clean(logoPath),
      address: address.trim(),
      addressLine1: _clean(addressLine1) ?? address.trim(),
      addressLine2: _clean(addressLine2),
      city: _clean(city),
      state: _clean(state),
      pinCode: _clean(pinCode),
      country: country.trim().isEmpty ? 'India' : country.trim(),
      isGstRegistered: resolvedGstRegistered,
      gstin: normalizedGstin,
      gstRegistrationType: _clean(gstRegistrationType),
      bankName: _clean(bankName),
      bankAccountHolder: _clean(bankAccountHolder),
      bankAccountNumber: _clean(bankAccountNumber),
      bankIfscCode: _cleanUpper(bankIfscCode),
      bankBranchName: _clean(bankBranchName),
      upiId: _clean(upiId),
      upiDisplayName: _clean(upiDisplayName),
      invoiceFooterText: _clean(invoiceFooterText),
      signaturePath: _clean(signaturePath),
      additionalNotes: _clean(additionalNotes),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
      isPendingSync: true,
    );

    await _saveLocally(draft);

    try {
      final response = await _apiClient.put<Map<String, dynamic>>(
        '/api/v1/business/profile',
        data: draft.toUpsertPayload(),
      );
      final synced = BusinessProfile.fromJson(response.data!);
      await _saveLocally(synced);
      return synced;
    } on NetworkException {
      return draft;
    }
  }

  Future<void> clearLocal() => _database.clearBusinessProfile();

  Future<void> _saveLocally(BusinessProfile profile) async {
    await _database.saveBusinessProfile(
      LocalBusinessProfilesCompanion.insert(
        id: profile.id,
        ownerId: profile.ownerId,
        businessName: profile.businessName,
        legalName: Value(profile.legalName),
        ownerName: profile.ownerName,
        phone: profile.phone,
        alternatePhone: Value(profile.alternatePhone),
        email: profile.email,
        businessType: Value(profile.businessType),
        description: Value(profile.description),
        logoPath: Value(profile.logoPath),
        address: profile.address,
        addressLine1: Value(profile.addressLine1),
        addressLine2: Value(profile.addressLine2),
        city: Value(profile.city),
        state: Value(profile.state),
        pinCode: Value(profile.pinCode),
        country: Value(profile.country),
        isGstRegistered: Value(profile.isGstRegistered),
        gstin: Value(profile.gstin),
        gstRegistrationType: Value(profile.gstRegistrationType),
        bankName: Value(profile.bankName),
        bankAccountHolder: Value(profile.bankAccountHolder),
        bankAccountNumber: Value(profile.bankAccountNumber),
        bankIfscCode: Value(profile.bankIfscCode),
        bankBranchName: Value(profile.bankBranchName),
        upiId: Value(profile.upiId),
        upiDisplayName: Value(profile.upiDisplayName),
        invoiceFooterText: Value(profile.invoiceFooterText),
        signaturePath: Value(profile.signaturePath),
        additionalNotes: Value(profile.additionalNotes),
        createdAt: profile.createdAt,
        updatedAt: profile.updatedAt,
        isPendingSync: Value(profile.isPendingSync),
      ),
    );
  }

  static String? _clean(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  static String? _cleanUpper(String? value) {
    final cleaned = _clean(value);
    return cleaned?.toUpperCase();
  }

  static BusinessProfile _mapRow(LocalBusinessProfile row) {
    return BusinessProfile(
      id: row.id,
      ownerId: row.ownerId,
      businessName: row.businessName,
      legalName: row.legalName,
      ownerName: row.ownerName,
      phone: row.phone,
      alternatePhone: row.alternatePhone,
      email: row.email,
      businessType: row.businessType,
      description: row.description,
      logoPath: row.logoPath,
      address: row.address,
      addressLine1: row.addressLine1,
      addressLine2: row.addressLine2,
      city: row.city,
      state: row.state,
      pinCode: row.pinCode,
      country: row.country,
      isGstRegistered: row.isGstRegistered,
      gstin: row.gstin,
      gstRegistrationType: row.gstRegistrationType,
      bankName: row.bankName,
      bankAccountHolder: row.bankAccountHolder,
      bankAccountNumber: row.bankAccountNumber,
      bankIfscCode: row.bankIfscCode,
      bankBranchName: row.bankBranchName,
      upiId: row.upiId,
      upiDisplayName: row.upiDisplayName,
      invoiceFooterText: row.invoiceFooterText,
      signaturePath: row.signaturePath,
      additionalNotes: row.additionalNotes,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      isPendingSync: row.isPendingSync,
    );
  }
}

final businessRepositoryProvider = Provider<BusinessRepository>((ref) {
  return BusinessRepository(
    database: ref.watch(appDatabaseProvider),
    apiClient: ref.watch(apiClientProvider),
  );
});
