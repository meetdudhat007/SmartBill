import 'package:equatable/equatable.dart';
import 'package:smartbill_app/core/utils/form_validators.dart';

class BusinessProfile extends Equatable {
  const BusinessProfile({
    required this.id,
    required this.ownerId,
    required this.businessName,
    this.legalName,
    required this.ownerName,
    required this.phone,
    this.alternatePhone,
    required this.email,
    this.businessType,
    this.description,
    this.logoPath,
    required this.address,
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.pinCode,
    this.country = 'India',
    this.isGstRegistered = false,
    this.gstin,
    this.gstRegistrationType,
    this.bankName,
    this.bankAccountHolder,
    this.bankAccountNumber,
    this.bankIfscCode,
    this.bankBranchName,
    this.upiId,
    this.upiDisplayName,
    this.invoiceFooterText,
    this.signaturePath,
    this.additionalNotes,
    required this.createdAt,
    required this.updatedAt,
    this.isPendingSync = false,
  });

  final String id;
  final String ownerId;

  // Basic Information
  final String businessName;
  final String? legalName;
  final String ownerName;
  final String phone;
  final String? alternatePhone;
  final String email;
  final String? businessType;
  final String? description;
  final String? logoPath;

  // Address Information
  final String address;
  final String? addressLine1;
  final String? addressLine2;
  final String? city;
  final String? state;
  final String? pinCode;
  final String country;

  // GST Information
  final bool isGstRegistered;
  final String? gstin;
  final String? gstRegistrationType;

  // Bank Information
  final String? bankName;
  final String? bankAccountHolder;
  final String? bankAccountNumber;
  final String? bankIfscCode;
  final String? bankBranchName;

  // UPI Information
  final String? upiId;
  final String? upiDisplayName;

  // Invoice Information
  final String? invoiceFooterText;
  final String? signaturePath;
  final String? additionalNotes;

  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPendingSync;

  static String? validateGstin(String? input) =>
      SmartBillValidators.validateOptionalGstin(input);

  String? get maskedBankAccountNumber {
    final raw = bankAccountNumber?.trim();
    if (raw == null || raw.isEmpty) return null;
    if (raw.length <= 4) return raw;
    return '${'•' * (raw.length - 4)}${raw.substring(raw.length - 4)}';
  }

  factory BusinessProfile.fromJson(Map<String, dynamic> json) {
    return BusinessProfile(
      id: json['id'] as String,
      ownerId: json['owner_id'] as String,
      businessName: json['business_name'] as String,
      legalName: json['legal_name'] as String?,
      ownerName: json['owner_name'] as String,
      phone: json['phone'] as String,
      alternatePhone: json['alternate_phone'] as String?,
      email: json['email'] as String,
      businessType: json['business_type'] as String?,
      description: json['description'] as String?,
      logoPath: json['logo_path'] as String?,
      address: json['address'] as String,
      addressLine1: json['address_line_1'] as String?,
      addressLine2: json['address_line_2'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      pinCode: json['pin_code'] as String?,
      country: (json['country'] as String?) ?? 'India',
      isGstRegistered: (json['is_gst_registered'] as bool?) ?? false,
      gstin: json['gstin'] as String?,
      gstRegistrationType: json['gst_registration_type'] as String?,
      bankName: json['bank_name'] as String?,
      bankAccountHolder: json['bank_account_holder'] as String?,
      bankAccountNumber: json['bank_account_number'] as String?,
      bankIfscCode: json['bank_ifsc_code'] as String?,
      bankBranchName: json['bank_branch_name'] as String?,
      upiId: json['upi_id'] as String?,
      upiDisplayName: json['upi_display_name'] as String?,
      invoiceFooterText: json['invoice_footer_text'] as String?,
      signaturePath: json['signature_path'] as String?,
      additionalNotes: json['additional_notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
      updatedAt: DateTime.parse(json['updated_at'] as String).toUtc(),
      isPendingSync: false,
    );
  }

  static String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  Map<String, dynamic> toUpsertPayload() {
    return {
      'business_name': businessName.trim(),
      'legal_name': _cleanOptional(legalName),
      'owner_name': ownerName.trim(),
      'phone': phone.trim(),
      'alternate_phone': _cleanOptional(alternatePhone),
      'email': email.trim().toLowerCase(),
      'business_type': _cleanOptional(businessType),
      'description': _cleanOptional(description),
      'logo_path': _cleanOptional(logoPath),
      'address': address.trim(),
      'address_line_1': _cleanOptional(addressLine1),
      'address_line_2': _cleanOptional(addressLine2),
      'city': _cleanOptional(city),
      'state': _cleanOptional(state),
      'pin_code': _cleanOptional(pinCode),
      'country': country.trim().isEmpty ? 'India' : country.trim(),
      'is_gst_registered': isGstRegistered,
      'gstin': _cleanOptional(gstin)?.toUpperCase(),
      'gst_registration_type': _cleanOptional(gstRegistrationType),
      'bank_name': _cleanOptional(bankName),
      'bank_account_holder': _cleanOptional(bankAccountHolder),
      'bank_account_number': _cleanOptional(bankAccountNumber),
      'bank_ifsc_code': _cleanOptional(bankIfscCode)?.toUpperCase(),
      'bank_branch_name': _cleanOptional(bankBranchName),
      'upi_id': _cleanOptional(upiId),
      'upi_display_name': _cleanOptional(upiDisplayName),
      'invoice_footer_text': _cleanOptional(invoiceFooterText),
      'signature_path': _cleanOptional(signaturePath),
      'additional_notes': _cleanOptional(additionalNotes),
    };
  }

  @override
  List<Object?> get props => [
        id,
        ownerId,
        businessName,
        legalName,
        ownerName,
        phone,
        alternatePhone,
        email,
        businessType,
        description,
        logoPath,
        address,
        addressLine1,
        addressLine2,
        city,
        state,
        pinCode,
        country,
        isGstRegistered,
        gstin,
        gstRegistrationType,
        bankName,
        bankAccountHolder,
        bankAccountNumber,
        bankIfscCode,
        bankBranchName,
        upiId,
        upiDisplayName,
        invoiceFooterText,
        signaturePath,
        additionalNotes,
        createdAt,
        updatedAt,
        isPendingSync,
      ];
}
