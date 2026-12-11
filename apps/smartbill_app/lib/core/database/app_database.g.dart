// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalBusinessProfilesTable extends LocalBusinessProfiles
    with TableInfo<$LocalBusinessProfilesTable, LocalBusinessProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalBusinessProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ownerIdMeta =
      const VerificationMeta('ownerId');
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
      'owner_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _businessNameMeta =
      const VerificationMeta('businessName');
  @override
  late final GeneratedColumn<String> businessName = GeneratedColumn<String>(
      'business_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _legalNameMeta =
      const VerificationMeta('legalName');
  @override
  late final GeneratedColumn<String> legalName = GeneratedColumn<String>(
      'legal_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _ownerNameMeta =
      const VerificationMeta('ownerName');
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
      'owner_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _alternatePhoneMeta =
      const VerificationMeta('alternatePhone');
  @override
  late final GeneratedColumn<String> alternatePhone = GeneratedColumn<String>(
      'alternate_phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _businessTypeMeta =
      const VerificationMeta('businessType');
  @override
  late final GeneratedColumn<String> businessType = GeneratedColumn<String>(
      'business_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _logoPathMeta =
      const VerificationMeta('logoPath');
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
      'logo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressLine1Meta =
      const VerificationMeta('addressLine1');
  @override
  late final GeneratedColumn<String> addressLine1 = GeneratedColumn<String>(
      'address_line1', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _addressLine2Meta =
      const VerificationMeta('addressLine2');
  @override
  late final GeneratedColumn<String> addressLine2 = GeneratedColumn<String>(
      'address_line2', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
      'city', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
      'state', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _pinCodeMeta =
      const VerificationMeta('pinCode');
  @override
  late final GeneratedColumn<String> pinCode = GeneratedColumn<String>(
      'pin_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _countryMeta =
      const VerificationMeta('country');
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
      'country', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('India'));
  static const VerificationMeta _isGstRegisteredMeta =
      const VerificationMeta('isGstRegistered');
  @override
  late final GeneratedColumn<bool> isGstRegistered = GeneratedColumn<bool>(
      'is_gst_registered', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_gst_registered" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _gstinMeta = const VerificationMeta('gstin');
  @override
  late final GeneratedColumn<String> gstin = GeneratedColumn<String>(
      'gstin', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _gstRegistrationTypeMeta =
      const VerificationMeta('gstRegistrationType');
  @override
  late final GeneratedColumn<String> gstRegistrationType =
      GeneratedColumn<String>('gst_registration_type', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bankNameMeta =
      const VerificationMeta('bankName');
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
      'bank_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bankAccountHolderMeta =
      const VerificationMeta('bankAccountHolder');
  @override
  late final GeneratedColumn<String> bankAccountHolder =
      GeneratedColumn<String>('bank_account_holder', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bankAccountNumberMeta =
      const VerificationMeta('bankAccountNumber');
  @override
  late final GeneratedColumn<String> bankAccountNumber =
      GeneratedColumn<String>('bank_account_number', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bankIfscCodeMeta =
      const VerificationMeta('bankIfscCode');
  @override
  late final GeneratedColumn<String> bankIfscCode = GeneratedColumn<String>(
      'bank_ifsc_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bankBranchNameMeta =
      const VerificationMeta('bankBranchName');
  @override
  late final GeneratedColumn<String> bankBranchName = GeneratedColumn<String>(
      'bank_branch_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _upiIdMeta = const VerificationMeta('upiId');
  @override
  late final GeneratedColumn<String> upiId = GeneratedColumn<String>(
      'upi_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _upiDisplayNameMeta =
      const VerificationMeta('upiDisplayName');
  @override
  late final GeneratedColumn<String> upiDisplayName = GeneratedColumn<String>(
      'upi_display_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _invoiceFooterTextMeta =
      const VerificationMeta('invoiceFooterText');
  @override
  late final GeneratedColumn<String> invoiceFooterText =
      GeneratedColumn<String>('invoice_footer_text', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _signaturePathMeta =
      const VerificationMeta('signaturePath');
  @override
  late final GeneratedColumn<String> signaturePath = GeneratedColumn<String>(
      'signature_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _additionalNotesMeta =
      const VerificationMeta('additionalNotes');
  @override
  late final GeneratedColumn<String> additionalNotes = GeneratedColumn<String>(
      'additional_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isPendingSyncMeta =
      const VerificationMeta('isPendingSync');
  @override
  late final GeneratedColumn<bool> isPendingSync = GeneratedColumn<bool>(
      'is_pending_sync', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_pending_sync" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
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
        isPendingSync
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_business_profiles';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocalBusinessProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(_ownerIdMeta,
          ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta));
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('business_name')) {
      context.handle(
          _businessNameMeta,
          businessName.isAcceptableOrUnknown(
              data['business_name']!, _businessNameMeta));
    } else if (isInserting) {
      context.missing(_businessNameMeta);
    }
    if (data.containsKey('legal_name')) {
      context.handle(_legalNameMeta,
          legalName.isAcceptableOrUnknown(data['legal_name']!, _legalNameMeta));
    }
    if (data.containsKey('owner_name')) {
      context.handle(_ownerNameMeta,
          ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta));
    } else if (isInserting) {
      context.missing(_ownerNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('alternate_phone')) {
      context.handle(
          _alternatePhoneMeta,
          alternatePhone.isAcceptableOrUnknown(
              data['alternate_phone']!, _alternatePhoneMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('business_type')) {
      context.handle(
          _businessTypeMeta,
          businessType.isAcceptableOrUnknown(
              data['business_type']!, _businessTypeMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('logo_path')) {
      context.handle(_logoPathMeta,
          logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('address_line1')) {
      context.handle(
          _addressLine1Meta,
          addressLine1.isAcceptableOrUnknown(
              data['address_line1']!, _addressLine1Meta));
    }
    if (data.containsKey('address_line2')) {
      context.handle(
          _addressLine2Meta,
          addressLine2.isAcceptableOrUnknown(
              data['address_line2']!, _addressLine2Meta));
    }
    if (data.containsKey('city')) {
      context.handle(
          _cityMeta, city.isAcceptableOrUnknown(data['city']!, _cityMeta));
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('pin_code')) {
      context.handle(_pinCodeMeta,
          pinCode.isAcceptableOrUnknown(data['pin_code']!, _pinCodeMeta));
    }
    if (data.containsKey('country')) {
      context.handle(_countryMeta,
          country.isAcceptableOrUnknown(data['country']!, _countryMeta));
    }
    if (data.containsKey('is_gst_registered')) {
      context.handle(
          _isGstRegisteredMeta,
          isGstRegistered.isAcceptableOrUnknown(
              data['is_gst_registered']!, _isGstRegisteredMeta));
    }
    if (data.containsKey('gstin')) {
      context.handle(
          _gstinMeta, gstin.isAcceptableOrUnknown(data['gstin']!, _gstinMeta));
    }
    if (data.containsKey('gst_registration_type')) {
      context.handle(
          _gstRegistrationTypeMeta,
          gstRegistrationType.isAcceptableOrUnknown(
              data['gst_registration_type']!, _gstRegistrationTypeMeta));
    }
    if (data.containsKey('bank_name')) {
      context.handle(_bankNameMeta,
          bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta));
    }
    if (data.containsKey('bank_account_holder')) {
      context.handle(
          _bankAccountHolderMeta,
          bankAccountHolder.isAcceptableOrUnknown(
              data['bank_account_holder']!, _bankAccountHolderMeta));
    }
    if (data.containsKey('bank_account_number')) {
      context.handle(
          _bankAccountNumberMeta,
          bankAccountNumber.isAcceptableOrUnknown(
              data['bank_account_number']!, _bankAccountNumberMeta));
    }
    if (data.containsKey('bank_ifsc_code')) {
      context.handle(
          _bankIfscCodeMeta,
          bankIfscCode.isAcceptableOrUnknown(
              data['bank_ifsc_code']!, _bankIfscCodeMeta));
    }
    if (data.containsKey('bank_branch_name')) {
      context.handle(
          _bankBranchNameMeta,
          bankBranchName.isAcceptableOrUnknown(
              data['bank_branch_name']!, _bankBranchNameMeta));
    }
    if (data.containsKey('upi_id')) {
      context.handle(
          _upiIdMeta, upiId.isAcceptableOrUnknown(data['upi_id']!, _upiIdMeta));
    }
    if (data.containsKey('upi_display_name')) {
      context.handle(
          _upiDisplayNameMeta,
          upiDisplayName.isAcceptableOrUnknown(
              data['upi_display_name']!, _upiDisplayNameMeta));
    }
    if (data.containsKey('invoice_footer_text')) {
      context.handle(
          _invoiceFooterTextMeta,
          invoiceFooterText.isAcceptableOrUnknown(
              data['invoice_footer_text']!, _invoiceFooterTextMeta));
    }
    if (data.containsKey('signature_path')) {
      context.handle(
          _signaturePathMeta,
          signaturePath.isAcceptableOrUnknown(
              data['signature_path']!, _signaturePathMeta));
    }
    if (data.containsKey('additional_notes')) {
      context.handle(
          _additionalNotesMeta,
          additionalNotes.isAcceptableOrUnknown(
              data['additional_notes']!, _additionalNotesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('is_pending_sync')) {
      context.handle(
          _isPendingSyncMeta,
          isPendingSync.isAcceptableOrUnknown(
              data['is_pending_sync']!, _isPendingSyncMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalBusinessProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalBusinessProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      ownerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}owner_id'])!,
      businessName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_name'])!,
      legalName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}legal_name']),
      ownerName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}owner_name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone'])!,
      alternatePhone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}alternate_phone']),
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      businessType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_type']),
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      logoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}logo_path']),
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address'])!,
      addressLine1: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address_line1']),
      addressLine2: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address_line2']),
      city: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}city']),
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state']),
      pinCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_code']),
      country: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country'])!,
      isGstRegistered: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_gst_registered'])!,
      gstin: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gstin']),
      gstRegistrationType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}gst_registration_type']),
      bankName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bank_name']),
      bankAccountHolder: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}bank_account_holder']),
      bankAccountNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}bank_account_number']),
      bankIfscCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bank_ifsc_code']),
      bankBranchName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}bank_branch_name']),
      upiId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}upi_id']),
      upiDisplayName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}upi_display_name']),
      invoiceFooterText: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}invoice_footer_text']),
      signaturePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}signature_path']),
      additionalNotes: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}additional_notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      isPendingSync: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_pending_sync'])!,
    );
  }

  @override
  $LocalBusinessProfilesTable createAlias(String alias) {
    return $LocalBusinessProfilesTable(attachedDatabase, alias);
  }
}

class LocalBusinessProfile extends DataClass
    implements Insertable<LocalBusinessProfile> {
  final String id;
  final String ownerId;
  final String businessName;
  final String? legalName;
  final String ownerName;
  final String phone;
  final String? alternatePhone;
  final String email;
  final String? businessType;
  final String? description;
  final String? logoPath;
  final String address;
  final String? addressLine1;
  final String? addressLine2;
  final String? city;
  final String? state;
  final String? pinCode;
  final String country;
  final bool isGstRegistered;
  final String? gstin;
  final String? gstRegistrationType;
  final String? bankName;
  final String? bankAccountHolder;
  final String? bankAccountNumber;
  final String? bankIfscCode;
  final String? bankBranchName;
  final String? upiId;
  final String? upiDisplayName;
  final String? invoiceFooterText;
  final String? signaturePath;
  final String? additionalNotes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPendingSync;
  const LocalBusinessProfile(
      {required this.id,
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
      required this.country,
      required this.isGstRegistered,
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
      required this.isPendingSync});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['owner_id'] = Variable<String>(ownerId);
    map['business_name'] = Variable<String>(businessName);
    if (!nullToAbsent || legalName != null) {
      map['legal_name'] = Variable<String>(legalName);
    }
    map['owner_name'] = Variable<String>(ownerName);
    map['phone'] = Variable<String>(phone);
    if (!nullToAbsent || alternatePhone != null) {
      map['alternate_phone'] = Variable<String>(alternatePhone);
    }
    map['email'] = Variable<String>(email);
    if (!nullToAbsent || businessType != null) {
      map['business_type'] = Variable<String>(businessType);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    map['address'] = Variable<String>(address);
    if (!nullToAbsent || addressLine1 != null) {
      map['address_line1'] = Variable<String>(addressLine1);
    }
    if (!nullToAbsent || addressLine2 != null) {
      map['address_line2'] = Variable<String>(addressLine2);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    if (!nullToAbsent || state != null) {
      map['state'] = Variable<String>(state);
    }
    if (!nullToAbsent || pinCode != null) {
      map['pin_code'] = Variable<String>(pinCode);
    }
    map['country'] = Variable<String>(country);
    map['is_gst_registered'] = Variable<bool>(isGstRegistered);
    if (!nullToAbsent || gstin != null) {
      map['gstin'] = Variable<String>(gstin);
    }
    if (!nullToAbsent || gstRegistrationType != null) {
      map['gst_registration_type'] = Variable<String>(gstRegistrationType);
    }
    if (!nullToAbsent || bankName != null) {
      map['bank_name'] = Variable<String>(bankName);
    }
    if (!nullToAbsent || bankAccountHolder != null) {
      map['bank_account_holder'] = Variable<String>(bankAccountHolder);
    }
    if (!nullToAbsent || bankAccountNumber != null) {
      map['bank_account_number'] = Variable<String>(bankAccountNumber);
    }
    if (!nullToAbsent || bankIfscCode != null) {
      map['bank_ifsc_code'] = Variable<String>(bankIfscCode);
    }
    if (!nullToAbsent || bankBranchName != null) {
      map['bank_branch_name'] = Variable<String>(bankBranchName);
    }
    if (!nullToAbsent || upiId != null) {
      map['upi_id'] = Variable<String>(upiId);
    }
    if (!nullToAbsent || upiDisplayName != null) {
      map['upi_display_name'] = Variable<String>(upiDisplayName);
    }
    if (!nullToAbsent || invoiceFooterText != null) {
      map['invoice_footer_text'] = Variable<String>(invoiceFooterText);
    }
    if (!nullToAbsent || signaturePath != null) {
      map['signature_path'] = Variable<String>(signaturePath);
    }
    if (!nullToAbsent || additionalNotes != null) {
      map['additional_notes'] = Variable<String>(additionalNotes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_pending_sync'] = Variable<bool>(isPendingSync);
    return map;
  }

  LocalBusinessProfilesCompanion toCompanion(bool nullToAbsent) {
    return LocalBusinessProfilesCompanion(
      id: Value(id),
      ownerId: Value(ownerId),
      businessName: Value(businessName),
      legalName: legalName == null && nullToAbsent
          ? const Value.absent()
          : Value(legalName),
      ownerName: Value(ownerName),
      phone: Value(phone),
      alternatePhone: alternatePhone == null && nullToAbsent
          ? const Value.absent()
          : Value(alternatePhone),
      email: Value(email),
      businessType: businessType == null && nullToAbsent
          ? const Value.absent()
          : Value(businessType),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
      address: Value(address),
      addressLine1: addressLine1 == null && nullToAbsent
          ? const Value.absent()
          : Value(addressLine1),
      addressLine2: addressLine2 == null && nullToAbsent
          ? const Value.absent()
          : Value(addressLine2),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      state:
          state == null && nullToAbsent ? const Value.absent() : Value(state),
      pinCode: pinCode == null && nullToAbsent
          ? const Value.absent()
          : Value(pinCode),
      country: Value(country),
      isGstRegistered: Value(isGstRegistered),
      gstin:
          gstin == null && nullToAbsent ? const Value.absent() : Value(gstin),
      gstRegistrationType: gstRegistrationType == null && nullToAbsent
          ? const Value.absent()
          : Value(gstRegistrationType),
      bankName: bankName == null && nullToAbsent
          ? const Value.absent()
          : Value(bankName),
      bankAccountHolder: bankAccountHolder == null && nullToAbsent
          ? const Value.absent()
          : Value(bankAccountHolder),
      bankAccountNumber: bankAccountNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(bankAccountNumber),
      bankIfscCode: bankIfscCode == null && nullToAbsent
          ? const Value.absent()
          : Value(bankIfscCode),
      bankBranchName: bankBranchName == null && nullToAbsent
          ? const Value.absent()
          : Value(bankBranchName),
      upiId:
          upiId == null && nullToAbsent ? const Value.absent() : Value(upiId),
      upiDisplayName: upiDisplayName == null && nullToAbsent
          ? const Value.absent()
          : Value(upiDisplayName),
      invoiceFooterText: invoiceFooterText == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceFooterText),
      signaturePath: signaturePath == null && nullToAbsent
          ? const Value.absent()
          : Value(signaturePath),
      additionalNotes: additionalNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(additionalNotes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isPendingSync: Value(isPendingSync),
    );
  }

  factory LocalBusinessProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalBusinessProfile(
      id: serializer.fromJson<String>(json['id']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      businessName: serializer.fromJson<String>(json['businessName']),
      legalName: serializer.fromJson<String?>(json['legalName']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      phone: serializer.fromJson<String>(json['phone']),
      alternatePhone: serializer.fromJson<String?>(json['alternatePhone']),
      email: serializer.fromJson<String>(json['email']),
      businessType: serializer.fromJson<String?>(json['businessType']),
      description: serializer.fromJson<String?>(json['description']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
      address: serializer.fromJson<String>(json['address']),
      addressLine1: serializer.fromJson<String?>(json['addressLine1']),
      addressLine2: serializer.fromJson<String?>(json['addressLine2']),
      city: serializer.fromJson<String?>(json['city']),
      state: serializer.fromJson<String?>(json['state']),
      pinCode: serializer.fromJson<String?>(json['pinCode']),
      country: serializer.fromJson<String>(json['country']),
      isGstRegistered: serializer.fromJson<bool>(json['isGstRegistered']),
      gstin: serializer.fromJson<String?>(json['gstin']),
      gstRegistrationType:
          serializer.fromJson<String?>(json['gstRegistrationType']),
      bankName: serializer.fromJson<String?>(json['bankName']),
      bankAccountHolder:
          serializer.fromJson<String?>(json['bankAccountHolder']),
      bankAccountNumber:
          serializer.fromJson<String?>(json['bankAccountNumber']),
      bankIfscCode: serializer.fromJson<String?>(json['bankIfscCode']),
      bankBranchName: serializer.fromJson<String?>(json['bankBranchName']),
      upiId: serializer.fromJson<String?>(json['upiId']),
      upiDisplayName: serializer.fromJson<String?>(json['upiDisplayName']),
      invoiceFooterText:
          serializer.fromJson<String?>(json['invoiceFooterText']),
      signaturePath: serializer.fromJson<String?>(json['signaturePath']),
      additionalNotes: serializer.fromJson<String?>(json['additionalNotes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isPendingSync: serializer.fromJson<bool>(json['isPendingSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerId': serializer.toJson<String>(ownerId),
      'businessName': serializer.toJson<String>(businessName),
      'legalName': serializer.toJson<String?>(legalName),
      'ownerName': serializer.toJson<String>(ownerName),
      'phone': serializer.toJson<String>(phone),
      'alternatePhone': serializer.toJson<String?>(alternatePhone),
      'email': serializer.toJson<String>(email),
      'businessType': serializer.toJson<String?>(businessType),
      'description': serializer.toJson<String?>(description),
      'logoPath': serializer.toJson<String?>(logoPath),
      'address': serializer.toJson<String>(address),
      'addressLine1': serializer.toJson<String?>(addressLine1),
      'addressLine2': serializer.toJson<String?>(addressLine2),
      'city': serializer.toJson<String?>(city),
      'state': serializer.toJson<String?>(state),
      'pinCode': serializer.toJson<String?>(pinCode),
      'country': serializer.toJson<String>(country),
      'isGstRegistered': serializer.toJson<bool>(isGstRegistered),
      'gstin': serializer.toJson<String?>(gstin),
      'gstRegistrationType': serializer.toJson<String?>(gstRegistrationType),
      'bankName': serializer.toJson<String?>(bankName),
      'bankAccountHolder': serializer.toJson<String?>(bankAccountHolder),
      'bankAccountNumber': serializer.toJson<String?>(bankAccountNumber),
      'bankIfscCode': serializer.toJson<String?>(bankIfscCode),
      'bankBranchName': serializer.toJson<String?>(bankBranchName),
      'upiId': serializer.toJson<String?>(upiId),
      'upiDisplayName': serializer.toJson<String?>(upiDisplayName),
      'invoiceFooterText': serializer.toJson<String?>(invoiceFooterText),
      'signaturePath': serializer.toJson<String?>(signaturePath),
      'additionalNotes': serializer.toJson<String?>(additionalNotes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isPendingSync': serializer.toJson<bool>(isPendingSync),
    };
  }

  LocalBusinessProfile copyWith(
          {String? id,
          String? ownerId,
          String? businessName,
          Value<String?> legalName = const Value.absent(),
          String? ownerName,
          String? phone,
          Value<String?> alternatePhone = const Value.absent(),
          String? email,
          Value<String?> businessType = const Value.absent(),
          Value<String?> description = const Value.absent(),
          Value<String?> logoPath = const Value.absent(),
          String? address,
          Value<String?> addressLine1 = const Value.absent(),
          Value<String?> addressLine2 = const Value.absent(),
          Value<String?> city = const Value.absent(),
          Value<String?> state = const Value.absent(),
          Value<String?> pinCode = const Value.absent(),
          String? country,
          bool? isGstRegistered,
          Value<String?> gstin = const Value.absent(),
          Value<String?> gstRegistrationType = const Value.absent(),
          Value<String?> bankName = const Value.absent(),
          Value<String?> bankAccountHolder = const Value.absent(),
          Value<String?> bankAccountNumber = const Value.absent(),
          Value<String?> bankIfscCode = const Value.absent(),
          Value<String?> bankBranchName = const Value.absent(),
          Value<String?> upiId = const Value.absent(),
          Value<String?> upiDisplayName = const Value.absent(),
          Value<String?> invoiceFooterText = const Value.absent(),
          Value<String?> signaturePath = const Value.absent(),
          Value<String?> additionalNotes = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt,
          bool? isPendingSync}) =>
      LocalBusinessProfile(
        id: id ?? this.id,
        ownerId: ownerId ?? this.ownerId,
        businessName: businessName ?? this.businessName,
        legalName: legalName.present ? legalName.value : this.legalName,
        ownerName: ownerName ?? this.ownerName,
        phone: phone ?? this.phone,
        alternatePhone:
            alternatePhone.present ? alternatePhone.value : this.alternatePhone,
        email: email ?? this.email,
        businessType:
            businessType.present ? businessType.value : this.businessType,
        description: description.present ? description.value : this.description,
        logoPath: logoPath.present ? logoPath.value : this.logoPath,
        address: address ?? this.address,
        addressLine1:
            addressLine1.present ? addressLine1.value : this.addressLine1,
        addressLine2:
            addressLine2.present ? addressLine2.value : this.addressLine2,
        city: city.present ? city.value : this.city,
        state: state.present ? state.value : this.state,
        pinCode: pinCode.present ? pinCode.value : this.pinCode,
        country: country ?? this.country,
        isGstRegistered: isGstRegistered ?? this.isGstRegistered,
        gstin: gstin.present ? gstin.value : this.gstin,
        gstRegistrationType: gstRegistrationType.present
            ? gstRegistrationType.value
            : this.gstRegistrationType,
        bankName: bankName.present ? bankName.value : this.bankName,
        bankAccountHolder: bankAccountHolder.present
            ? bankAccountHolder.value
            : this.bankAccountHolder,
        bankAccountNumber: bankAccountNumber.present
            ? bankAccountNumber.value
            : this.bankAccountNumber,
        bankIfscCode:
            bankIfscCode.present ? bankIfscCode.value : this.bankIfscCode,
        bankBranchName:
            bankBranchName.present ? bankBranchName.value : this.bankBranchName,
        upiId: upiId.present ? upiId.value : this.upiId,
        upiDisplayName:
            upiDisplayName.present ? upiDisplayName.value : this.upiDisplayName,
        invoiceFooterText: invoiceFooterText.present
            ? invoiceFooterText.value
            : this.invoiceFooterText,
        signaturePath:
            signaturePath.present ? signaturePath.value : this.signaturePath,
        additionalNotes: additionalNotes.present
            ? additionalNotes.value
            : this.additionalNotes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        isPendingSync: isPendingSync ?? this.isPendingSync,
      );
  LocalBusinessProfile copyWithCompanion(LocalBusinessProfilesCompanion data) {
    return LocalBusinessProfile(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      businessName: data.businessName.present
          ? data.businessName.value
          : this.businessName,
      legalName: data.legalName.present ? data.legalName.value : this.legalName,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      phone: data.phone.present ? data.phone.value : this.phone,
      alternatePhone: data.alternatePhone.present
          ? data.alternatePhone.value
          : this.alternatePhone,
      email: data.email.present ? data.email.value : this.email,
      businessType: data.businessType.present
          ? data.businessType.value
          : this.businessType,
      description:
          data.description.present ? data.description.value : this.description,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
      address: data.address.present ? data.address.value : this.address,
      addressLine1: data.addressLine1.present
          ? data.addressLine1.value
          : this.addressLine1,
      addressLine2: data.addressLine2.present
          ? data.addressLine2.value
          : this.addressLine2,
      city: data.city.present ? data.city.value : this.city,
      state: data.state.present ? data.state.value : this.state,
      pinCode: data.pinCode.present ? data.pinCode.value : this.pinCode,
      country: data.country.present ? data.country.value : this.country,
      isGstRegistered: data.isGstRegistered.present
          ? data.isGstRegistered.value
          : this.isGstRegistered,
      gstin: data.gstin.present ? data.gstin.value : this.gstin,
      gstRegistrationType: data.gstRegistrationType.present
          ? data.gstRegistrationType.value
          : this.gstRegistrationType,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      bankAccountHolder: data.bankAccountHolder.present
          ? data.bankAccountHolder.value
          : this.bankAccountHolder,
      bankAccountNumber: data.bankAccountNumber.present
          ? data.bankAccountNumber.value
          : this.bankAccountNumber,
      bankIfscCode: data.bankIfscCode.present
          ? data.bankIfscCode.value
          : this.bankIfscCode,
      bankBranchName: data.bankBranchName.present
          ? data.bankBranchName.value
          : this.bankBranchName,
      upiId: data.upiId.present ? data.upiId.value : this.upiId,
      upiDisplayName: data.upiDisplayName.present
          ? data.upiDisplayName.value
          : this.upiDisplayName,
      invoiceFooterText: data.invoiceFooterText.present
          ? data.invoiceFooterText.value
          : this.invoiceFooterText,
      signaturePath: data.signaturePath.present
          ? data.signaturePath.value
          : this.signaturePath,
      additionalNotes: data.additionalNotes.present
          ? data.additionalNotes.value
          : this.additionalNotes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isPendingSync: data.isPendingSync.present
          ? data.isPendingSync.value
          : this.isPendingSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalBusinessProfile(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('businessName: $businessName, ')
          ..write('legalName: $legalName, ')
          ..write('ownerName: $ownerName, ')
          ..write('phone: $phone, ')
          ..write('alternatePhone: $alternatePhone, ')
          ..write('email: $email, ')
          ..write('businessType: $businessType, ')
          ..write('description: $description, ')
          ..write('logoPath: $logoPath, ')
          ..write('address: $address, ')
          ..write('addressLine1: $addressLine1, ')
          ..write('addressLine2: $addressLine2, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('pinCode: $pinCode, ')
          ..write('country: $country, ')
          ..write('isGstRegistered: $isGstRegistered, ')
          ..write('gstin: $gstin, ')
          ..write('gstRegistrationType: $gstRegistrationType, ')
          ..write('bankName: $bankName, ')
          ..write('bankAccountHolder: $bankAccountHolder, ')
          ..write('bankAccountNumber: $bankAccountNumber, ')
          ..write('bankIfscCode: $bankIfscCode, ')
          ..write('bankBranchName: $bankBranchName, ')
          ..write('upiId: $upiId, ')
          ..write('upiDisplayName: $upiDisplayName, ')
          ..write('invoiceFooterText: $invoiceFooterText, ')
          ..write('signaturePath: $signaturePath, ')
          ..write('additionalNotes: $additionalNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isPendingSync: $isPendingSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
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
        isPendingSync
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalBusinessProfile &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.businessName == this.businessName &&
          other.legalName == this.legalName &&
          other.ownerName == this.ownerName &&
          other.phone == this.phone &&
          other.alternatePhone == this.alternatePhone &&
          other.email == this.email &&
          other.businessType == this.businessType &&
          other.description == this.description &&
          other.logoPath == this.logoPath &&
          other.address == this.address &&
          other.addressLine1 == this.addressLine1 &&
          other.addressLine2 == this.addressLine2 &&
          other.city == this.city &&
          other.state == this.state &&
          other.pinCode == this.pinCode &&
          other.country == this.country &&
          other.isGstRegistered == this.isGstRegistered &&
          other.gstin == this.gstin &&
          other.gstRegistrationType == this.gstRegistrationType &&
          other.bankName == this.bankName &&
          other.bankAccountHolder == this.bankAccountHolder &&
          other.bankAccountNumber == this.bankAccountNumber &&
          other.bankIfscCode == this.bankIfscCode &&
          other.bankBranchName == this.bankBranchName &&
          other.upiId == this.upiId &&
          other.upiDisplayName == this.upiDisplayName &&
          other.invoiceFooterText == this.invoiceFooterText &&
          other.signaturePath == this.signaturePath &&
          other.additionalNotes == this.additionalNotes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isPendingSync == this.isPendingSync);
}

class LocalBusinessProfilesCompanion
    extends UpdateCompanion<LocalBusinessProfile> {
  final Value<String> id;
  final Value<String> ownerId;
  final Value<String> businessName;
  final Value<String?> legalName;
  final Value<String> ownerName;
  final Value<String> phone;
  final Value<String?> alternatePhone;
  final Value<String> email;
  final Value<String?> businessType;
  final Value<String?> description;
  final Value<String?> logoPath;
  final Value<String> address;
  final Value<String?> addressLine1;
  final Value<String?> addressLine2;
  final Value<String?> city;
  final Value<String?> state;
  final Value<String?> pinCode;
  final Value<String> country;
  final Value<bool> isGstRegistered;
  final Value<String?> gstin;
  final Value<String?> gstRegistrationType;
  final Value<String?> bankName;
  final Value<String?> bankAccountHolder;
  final Value<String?> bankAccountNumber;
  final Value<String?> bankIfscCode;
  final Value<String?> bankBranchName;
  final Value<String?> upiId;
  final Value<String?> upiDisplayName;
  final Value<String?> invoiceFooterText;
  final Value<String?> signaturePath;
  final Value<String?> additionalNotes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isPendingSync;
  final Value<int> rowid;
  const LocalBusinessProfilesCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.businessName = const Value.absent(),
    this.legalName = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.phone = const Value.absent(),
    this.alternatePhone = const Value.absent(),
    this.email = const Value.absent(),
    this.businessType = const Value.absent(),
    this.description = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.address = const Value.absent(),
    this.addressLine1 = const Value.absent(),
    this.addressLine2 = const Value.absent(),
    this.city = const Value.absent(),
    this.state = const Value.absent(),
    this.pinCode = const Value.absent(),
    this.country = const Value.absent(),
    this.isGstRegistered = const Value.absent(),
    this.gstin = const Value.absent(),
    this.gstRegistrationType = const Value.absent(),
    this.bankName = const Value.absent(),
    this.bankAccountHolder = const Value.absent(),
    this.bankAccountNumber = const Value.absent(),
    this.bankIfscCode = const Value.absent(),
    this.bankBranchName = const Value.absent(),
    this.upiId = const Value.absent(),
    this.upiDisplayName = const Value.absent(),
    this.invoiceFooterText = const Value.absent(),
    this.signaturePath = const Value.absent(),
    this.additionalNotes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isPendingSync = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalBusinessProfilesCompanion.insert({
    required String id,
    required String ownerId,
    required String businessName,
    this.legalName = const Value.absent(),
    required String ownerName,
    required String phone,
    this.alternatePhone = const Value.absent(),
    required String email,
    this.businessType = const Value.absent(),
    this.description = const Value.absent(),
    this.logoPath = const Value.absent(),
    required String address,
    this.addressLine1 = const Value.absent(),
    this.addressLine2 = const Value.absent(),
    this.city = const Value.absent(),
    this.state = const Value.absent(),
    this.pinCode = const Value.absent(),
    this.country = const Value.absent(),
    this.isGstRegistered = const Value.absent(),
    this.gstin = const Value.absent(),
    this.gstRegistrationType = const Value.absent(),
    this.bankName = const Value.absent(),
    this.bankAccountHolder = const Value.absent(),
    this.bankAccountNumber = const Value.absent(),
    this.bankIfscCode = const Value.absent(),
    this.bankBranchName = const Value.absent(),
    this.upiId = const Value.absent(),
    this.upiDisplayName = const Value.absent(),
    this.invoiceFooterText = const Value.absent(),
    this.signaturePath = const Value.absent(),
    this.additionalNotes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isPendingSync = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        ownerId = Value(ownerId),
        businessName = Value(businessName),
        ownerName = Value(ownerName),
        phone = Value(phone),
        email = Value(email),
        address = Value(address),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<LocalBusinessProfile> custom({
    Expression<String>? id,
    Expression<String>? ownerId,
    Expression<String>? businessName,
    Expression<String>? legalName,
    Expression<String>? ownerName,
    Expression<String>? phone,
    Expression<String>? alternatePhone,
    Expression<String>? email,
    Expression<String>? businessType,
    Expression<String>? description,
    Expression<String>? logoPath,
    Expression<String>? address,
    Expression<String>? addressLine1,
    Expression<String>? addressLine2,
    Expression<String>? city,
    Expression<String>? state,
    Expression<String>? pinCode,
    Expression<String>? country,
    Expression<bool>? isGstRegistered,
    Expression<String>? gstin,
    Expression<String>? gstRegistrationType,
    Expression<String>? bankName,
    Expression<String>? bankAccountHolder,
    Expression<String>? bankAccountNumber,
    Expression<String>? bankIfscCode,
    Expression<String>? bankBranchName,
    Expression<String>? upiId,
    Expression<String>? upiDisplayName,
    Expression<String>? invoiceFooterText,
    Expression<String>? signaturePath,
    Expression<String>? additionalNotes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isPendingSync,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (businessName != null) 'business_name': businessName,
      if (legalName != null) 'legal_name': legalName,
      if (ownerName != null) 'owner_name': ownerName,
      if (phone != null) 'phone': phone,
      if (alternatePhone != null) 'alternate_phone': alternatePhone,
      if (email != null) 'email': email,
      if (businessType != null) 'business_type': businessType,
      if (description != null) 'description': description,
      if (logoPath != null) 'logo_path': logoPath,
      if (address != null) 'address': address,
      if (addressLine1 != null) 'address_line1': addressLine1,
      if (addressLine2 != null) 'address_line2': addressLine2,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (pinCode != null) 'pin_code': pinCode,
      if (country != null) 'country': country,
      if (isGstRegistered != null) 'is_gst_registered': isGstRegistered,
      if (gstin != null) 'gstin': gstin,
      if (gstRegistrationType != null)
        'gst_registration_type': gstRegistrationType,
      if (bankName != null) 'bank_name': bankName,
      if (bankAccountHolder != null) 'bank_account_holder': bankAccountHolder,
      if (bankAccountNumber != null) 'bank_account_number': bankAccountNumber,
      if (bankIfscCode != null) 'bank_ifsc_code': bankIfscCode,
      if (bankBranchName != null) 'bank_branch_name': bankBranchName,
      if (upiId != null) 'upi_id': upiId,
      if (upiDisplayName != null) 'upi_display_name': upiDisplayName,
      if (invoiceFooterText != null) 'invoice_footer_text': invoiceFooterText,
      if (signaturePath != null) 'signature_path': signaturePath,
      if (additionalNotes != null) 'additional_notes': additionalNotes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isPendingSync != null) 'is_pending_sync': isPendingSync,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalBusinessProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? ownerId,
      Value<String>? businessName,
      Value<String?>? legalName,
      Value<String>? ownerName,
      Value<String>? phone,
      Value<String?>? alternatePhone,
      Value<String>? email,
      Value<String?>? businessType,
      Value<String?>? description,
      Value<String?>? logoPath,
      Value<String>? address,
      Value<String?>? addressLine1,
      Value<String?>? addressLine2,
      Value<String?>? city,
      Value<String?>? state,
      Value<String?>? pinCode,
      Value<String>? country,
      Value<bool>? isGstRegistered,
      Value<String?>? gstin,
      Value<String?>? gstRegistrationType,
      Value<String?>? bankName,
      Value<String?>? bankAccountHolder,
      Value<String?>? bankAccountNumber,
      Value<String?>? bankIfscCode,
      Value<String?>? bankBranchName,
      Value<String?>? upiId,
      Value<String?>? upiDisplayName,
      Value<String?>? invoiceFooterText,
      Value<String?>? signaturePath,
      Value<String?>? additionalNotes,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<bool>? isPendingSync,
      Value<int>? rowid}) {
    return LocalBusinessProfilesCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      businessName: businessName ?? this.businessName,
      legalName: legalName ?? this.legalName,
      ownerName: ownerName ?? this.ownerName,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      email: email ?? this.email,
      businessType: businessType ?? this.businessType,
      description: description ?? this.description,
      logoPath: logoPath ?? this.logoPath,
      address: address ?? this.address,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      country: country ?? this.country,
      isGstRegistered: isGstRegistered ?? this.isGstRegistered,
      gstin: gstin ?? this.gstin,
      gstRegistrationType: gstRegistrationType ?? this.gstRegistrationType,
      bankName: bankName ?? this.bankName,
      bankAccountHolder: bankAccountHolder ?? this.bankAccountHolder,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
      bankIfscCode: bankIfscCode ?? this.bankIfscCode,
      bankBranchName: bankBranchName ?? this.bankBranchName,
      upiId: upiId ?? this.upiId,
      upiDisplayName: upiDisplayName ?? this.upiDisplayName,
      invoiceFooterText: invoiceFooterText ?? this.invoiceFooterText,
      signaturePath: signaturePath ?? this.signaturePath,
      additionalNotes: additionalNotes ?? this.additionalNotes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPendingSync: isPendingSync ?? this.isPendingSync,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (businessName.present) {
      map['business_name'] = Variable<String>(businessName.value);
    }
    if (legalName.present) {
      map['legal_name'] = Variable<String>(legalName.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (alternatePhone.present) {
      map['alternate_phone'] = Variable<String>(alternatePhone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (businessType.present) {
      map['business_type'] = Variable<String>(businessType.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (addressLine1.present) {
      map['address_line1'] = Variable<String>(addressLine1.value);
    }
    if (addressLine2.present) {
      map['address_line2'] = Variable<String>(addressLine2.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (pinCode.present) {
      map['pin_code'] = Variable<String>(pinCode.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (isGstRegistered.present) {
      map['is_gst_registered'] = Variable<bool>(isGstRegistered.value);
    }
    if (gstin.present) {
      map['gstin'] = Variable<String>(gstin.value);
    }
    if (gstRegistrationType.present) {
      map['gst_registration_type'] =
          Variable<String>(gstRegistrationType.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (bankAccountHolder.present) {
      map['bank_account_holder'] = Variable<String>(bankAccountHolder.value);
    }
    if (bankAccountNumber.present) {
      map['bank_account_number'] = Variable<String>(bankAccountNumber.value);
    }
    if (bankIfscCode.present) {
      map['bank_ifsc_code'] = Variable<String>(bankIfscCode.value);
    }
    if (bankBranchName.present) {
      map['bank_branch_name'] = Variable<String>(bankBranchName.value);
    }
    if (upiId.present) {
      map['upi_id'] = Variable<String>(upiId.value);
    }
    if (upiDisplayName.present) {
      map['upi_display_name'] = Variable<String>(upiDisplayName.value);
    }
    if (invoiceFooterText.present) {
      map['invoice_footer_text'] = Variable<String>(invoiceFooterText.value);
    }
    if (signaturePath.present) {
      map['signature_path'] = Variable<String>(signaturePath.value);
    }
    if (additionalNotes.present) {
      map['additional_notes'] = Variable<String>(additionalNotes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isPendingSync.present) {
      map['is_pending_sync'] = Variable<bool>(isPendingSync.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalBusinessProfilesCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('businessName: $businessName, ')
          ..write('legalName: $legalName, ')
          ..write('ownerName: $ownerName, ')
          ..write('phone: $phone, ')
          ..write('alternatePhone: $alternatePhone, ')
          ..write('email: $email, ')
          ..write('businessType: $businessType, ')
          ..write('description: $description, ')
          ..write('logoPath: $logoPath, ')
          ..write('address: $address, ')
          ..write('addressLine1: $addressLine1, ')
          ..write('addressLine2: $addressLine2, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('pinCode: $pinCode, ')
          ..write('country: $country, ')
          ..write('isGstRegistered: $isGstRegistered, ')
          ..write('gstin: $gstin, ')
          ..write('gstRegistrationType: $gstRegistrationType, ')
          ..write('bankName: $bankName, ')
          ..write('bankAccountHolder: $bankAccountHolder, ')
          ..write('bankAccountNumber: $bankAccountNumber, ')
          ..write('bankIfscCode: $bankIfscCode, ')
          ..write('bankBranchName: $bankBranchName, ')
          ..write('upiId: $upiId, ')
          ..write('upiDisplayName: $upiDisplayName, ')
          ..write('invoiceFooterText: $invoiceFooterText, ')
          ..write('signaturePath: $signaturePath, ')
          ..write('additionalNotes: $additionalNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isPendingSync: $isPendingSync, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalCustomersTable extends LocalCustomers
    with TableInfo<$LocalCustomersTable, LocalCustomer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalCustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _businessIdMeta =
      const VerificationMeta('businessId');
  @override
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
      'business_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerTypeMeta =
      const VerificationMeta('customerType');
  @override
  late final GeneratedColumn<String> customerType = GeneratedColumn<String>(
      'customer_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _companyNameMeta =
      const VerificationMeta('companyName');
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
      'company_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _alternatePhoneMeta =
      const VerificationMeta('alternatePhone');
  @override
  late final GeneratedColumn<String> alternatePhone = GeneratedColumn<String>(
      'alternate_phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _gstinMeta = const VerificationMeta('gstin');
  @override
  late final GeneratedColumn<String> gstin = GeneratedColumn<String>(
      'gstin', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _billingAddressMeta =
      const VerificationMeta('billingAddress');
  @override
  late final GeneratedColumn<String> billingAddress = GeneratedColumn<String>(
      'billing_address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _shippingAddressMeta =
      const VerificationMeta('shippingAddress');
  @override
  late final GeneratedColumn<String> shippingAddress = GeneratedColumn<String>(
      'shipping_address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
      'city', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
      'state', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _pinCodeMeta =
      const VerificationMeta('pinCode');
  @override
  late final GeneratedColumn<String> pinCode = GeneratedColumn<String>(
      'pin_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _countryMeta =
      const VerificationMeta('country');
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
      'country', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('India'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        businessId,
        customerType,
        name,
        companyName,
        phone,
        alternatePhone,
        email,
        gstin,
        billingAddress,
        shippingAddress,
        city,
        state,
        pinCode,
        country,
        notes,
        isActive,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_customers';
  @override
  VerificationContext validateIntegrity(Insertable<LocalCustomer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('business_id')) {
      context.handle(
          _businessIdMeta,
          businessId.isAcceptableOrUnknown(
              data['business_id']!, _businessIdMeta));
    } else if (isInserting) {
      context.missing(_businessIdMeta);
    }
    if (data.containsKey('customer_type')) {
      context.handle(
          _customerTypeMeta,
          customerType.isAcceptableOrUnknown(
              data['customer_type']!, _customerTypeMeta));
    } else if (isInserting) {
      context.missing(_customerTypeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('company_name')) {
      context.handle(
          _companyNameMeta,
          companyName.isAcceptableOrUnknown(
              data['company_name']!, _companyNameMeta));
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('alternate_phone')) {
      context.handle(
          _alternatePhoneMeta,
          alternatePhone.isAcceptableOrUnknown(
              data['alternate_phone']!, _alternatePhoneMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('gstin')) {
      context.handle(
          _gstinMeta, gstin.isAcceptableOrUnknown(data['gstin']!, _gstinMeta));
    }
    if (data.containsKey('billing_address')) {
      context.handle(
          _billingAddressMeta,
          billingAddress.isAcceptableOrUnknown(
              data['billing_address']!, _billingAddressMeta));
    }
    if (data.containsKey('shipping_address')) {
      context.handle(
          _shippingAddressMeta,
          shippingAddress.isAcceptableOrUnknown(
              data['shipping_address']!, _shippingAddressMeta));
    }
    if (data.containsKey('city')) {
      context.handle(
          _cityMeta, city.isAcceptableOrUnknown(data['city']!, _cityMeta));
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('pin_code')) {
      context.handle(_pinCodeMeta,
          pinCode.isAcceptableOrUnknown(data['pin_code']!, _pinCodeMeta));
    }
    if (data.containsKey('country')) {
      context.handle(_countryMeta,
          country.isAcceptableOrUnknown(data['country']!, _countryMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalCustomer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalCustomer(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      businessId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_id'])!,
      customerType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_type'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      companyName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}company_name']),
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      alternatePhone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}alternate_phone']),
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      gstin: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gstin']),
      billingAddress: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}billing_address']),
      shippingAddress: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}shipping_address']),
      city: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}city']),
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state']),
      pinCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_code']),
      country: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $LocalCustomersTable createAlias(String alias) {
    return $LocalCustomersTable(attachedDatabase, alias);
  }
}

class LocalCustomer extends DataClass implements Insertable<LocalCustomer> {
  final String id;
  final String businessId;
  final String customerType;
  final String name;
  final String? companyName;
  final String? phone;
  final String? alternatePhone;
  final String? email;
  final String? gstin;
  final String? billingAddress;
  final String? shippingAddress;
  final String? city;
  final String? state;
  final String? pinCode;
  final String country;
  final String? notes;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalCustomer(
      {required this.id,
      required this.businessId,
      required this.customerType,
      required this.name,
      this.companyName,
      this.phone,
      this.alternatePhone,
      this.email,
      this.gstin,
      this.billingAddress,
      this.shippingAddress,
      this.city,
      this.state,
      this.pinCode,
      required this.country,
      this.notes,
      required this.isActive,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['business_id'] = Variable<String>(businessId);
    map['customer_type'] = Variable<String>(customerType);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || companyName != null) {
      map['company_name'] = Variable<String>(companyName);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || alternatePhone != null) {
      map['alternate_phone'] = Variable<String>(alternatePhone);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || gstin != null) {
      map['gstin'] = Variable<String>(gstin);
    }
    if (!nullToAbsent || billingAddress != null) {
      map['billing_address'] = Variable<String>(billingAddress);
    }
    if (!nullToAbsent || shippingAddress != null) {
      map['shipping_address'] = Variable<String>(shippingAddress);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    if (!nullToAbsent || state != null) {
      map['state'] = Variable<String>(state);
    }
    if (!nullToAbsent || pinCode != null) {
      map['pin_code'] = Variable<String>(pinCode);
    }
    map['country'] = Variable<String>(country);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalCustomersCompanion toCompanion(bool nullToAbsent) {
    return LocalCustomersCompanion(
      id: Value(id),
      businessId: Value(businessId),
      customerType: Value(customerType),
      name: Value(name),
      companyName: companyName == null && nullToAbsent
          ? const Value.absent()
          : Value(companyName),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      alternatePhone: alternatePhone == null && nullToAbsent
          ? const Value.absent()
          : Value(alternatePhone),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      gstin:
          gstin == null && nullToAbsent ? const Value.absent() : Value(gstin),
      billingAddress: billingAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(billingAddress),
      shippingAddress: shippingAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(shippingAddress),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      state:
          state == null && nullToAbsent ? const Value.absent() : Value(state),
      pinCode: pinCode == null && nullToAbsent
          ? const Value.absent()
          : Value(pinCode),
      country: Value(country),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalCustomer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalCustomer(
      id: serializer.fromJson<String>(json['id']),
      businessId: serializer.fromJson<String>(json['businessId']),
      customerType: serializer.fromJson<String>(json['customerType']),
      name: serializer.fromJson<String>(json['name']),
      companyName: serializer.fromJson<String?>(json['companyName']),
      phone: serializer.fromJson<String?>(json['phone']),
      alternatePhone: serializer.fromJson<String?>(json['alternatePhone']),
      email: serializer.fromJson<String?>(json['email']),
      gstin: serializer.fromJson<String?>(json['gstin']),
      billingAddress: serializer.fromJson<String?>(json['billingAddress']),
      shippingAddress: serializer.fromJson<String?>(json['shippingAddress']),
      city: serializer.fromJson<String?>(json['city']),
      state: serializer.fromJson<String?>(json['state']),
      pinCode: serializer.fromJson<String?>(json['pinCode']),
      country: serializer.fromJson<String>(json['country']),
      notes: serializer.fromJson<String?>(json['notes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'businessId': serializer.toJson<String>(businessId),
      'customerType': serializer.toJson<String>(customerType),
      'name': serializer.toJson<String>(name),
      'companyName': serializer.toJson<String?>(companyName),
      'phone': serializer.toJson<String?>(phone),
      'alternatePhone': serializer.toJson<String?>(alternatePhone),
      'email': serializer.toJson<String?>(email),
      'gstin': serializer.toJson<String?>(gstin),
      'billingAddress': serializer.toJson<String?>(billingAddress),
      'shippingAddress': serializer.toJson<String?>(shippingAddress),
      'city': serializer.toJson<String?>(city),
      'state': serializer.toJson<String?>(state),
      'pinCode': serializer.toJson<String?>(pinCode),
      'country': serializer.toJson<String>(country),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalCustomer copyWith(
          {String? id,
          String? businessId,
          String? customerType,
          String? name,
          Value<String?> companyName = const Value.absent(),
          Value<String?> phone = const Value.absent(),
          Value<String?> alternatePhone = const Value.absent(),
          Value<String?> email = const Value.absent(),
          Value<String?> gstin = const Value.absent(),
          Value<String?> billingAddress = const Value.absent(),
          Value<String?> shippingAddress = const Value.absent(),
          Value<String?> city = const Value.absent(),
          Value<String?> state = const Value.absent(),
          Value<String?> pinCode = const Value.absent(),
          String? country,
          Value<String?> notes = const Value.absent(),
          bool? isActive,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      LocalCustomer(
        id: id ?? this.id,
        businessId: businessId ?? this.businessId,
        customerType: customerType ?? this.customerType,
        name: name ?? this.name,
        companyName: companyName.present ? companyName.value : this.companyName,
        phone: phone.present ? phone.value : this.phone,
        alternatePhone:
            alternatePhone.present ? alternatePhone.value : this.alternatePhone,
        email: email.present ? email.value : this.email,
        gstin: gstin.present ? gstin.value : this.gstin,
        billingAddress:
            billingAddress.present ? billingAddress.value : this.billingAddress,
        shippingAddress: shippingAddress.present
            ? shippingAddress.value
            : this.shippingAddress,
        city: city.present ? city.value : this.city,
        state: state.present ? state.value : this.state,
        pinCode: pinCode.present ? pinCode.value : this.pinCode,
        country: country ?? this.country,
        notes: notes.present ? notes.value : this.notes,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  LocalCustomer copyWithCompanion(LocalCustomersCompanion data) {
    return LocalCustomer(
      id: data.id.present ? data.id.value : this.id,
      businessId:
          data.businessId.present ? data.businessId.value : this.businessId,
      customerType: data.customerType.present
          ? data.customerType.value
          : this.customerType,
      name: data.name.present ? data.name.value : this.name,
      companyName:
          data.companyName.present ? data.companyName.value : this.companyName,
      phone: data.phone.present ? data.phone.value : this.phone,
      alternatePhone: data.alternatePhone.present
          ? data.alternatePhone.value
          : this.alternatePhone,
      email: data.email.present ? data.email.value : this.email,
      gstin: data.gstin.present ? data.gstin.value : this.gstin,
      billingAddress: data.billingAddress.present
          ? data.billingAddress.value
          : this.billingAddress,
      shippingAddress: data.shippingAddress.present
          ? data.shippingAddress.value
          : this.shippingAddress,
      city: data.city.present ? data.city.value : this.city,
      state: data.state.present ? data.state.value : this.state,
      pinCode: data.pinCode.present ? data.pinCode.value : this.pinCode,
      country: data.country.present ? data.country.value : this.country,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalCustomer(')
          ..write('id: $id, ')
          ..write('businessId: $businessId, ')
          ..write('customerType: $customerType, ')
          ..write('name: $name, ')
          ..write('companyName: $companyName, ')
          ..write('phone: $phone, ')
          ..write('alternatePhone: $alternatePhone, ')
          ..write('email: $email, ')
          ..write('gstin: $gstin, ')
          ..write('billingAddress: $billingAddress, ')
          ..write('shippingAddress: $shippingAddress, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('pinCode: $pinCode, ')
          ..write('country: $country, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      businessId,
      customerType,
      name,
      companyName,
      phone,
      alternatePhone,
      email,
      gstin,
      billingAddress,
      shippingAddress,
      city,
      state,
      pinCode,
      country,
      notes,
      isActive,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalCustomer &&
          other.id == this.id &&
          other.businessId == this.businessId &&
          other.customerType == this.customerType &&
          other.name == this.name &&
          other.companyName == this.companyName &&
          other.phone == this.phone &&
          other.alternatePhone == this.alternatePhone &&
          other.email == this.email &&
          other.gstin == this.gstin &&
          other.billingAddress == this.billingAddress &&
          other.shippingAddress == this.shippingAddress &&
          other.city == this.city &&
          other.state == this.state &&
          other.pinCode == this.pinCode &&
          other.country == this.country &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalCustomersCompanion extends UpdateCompanion<LocalCustomer> {
  final Value<String> id;
  final Value<String> businessId;
  final Value<String> customerType;
  final Value<String> name;
  final Value<String?> companyName;
  final Value<String?> phone;
  final Value<String?> alternatePhone;
  final Value<String?> email;
  final Value<String?> gstin;
  final Value<String?> billingAddress;
  final Value<String?> shippingAddress;
  final Value<String?> city;
  final Value<String?> state;
  final Value<String?> pinCode;
  final Value<String> country;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalCustomersCompanion({
    this.id = const Value.absent(),
    this.businessId = const Value.absent(),
    this.customerType = const Value.absent(),
    this.name = const Value.absent(),
    this.companyName = const Value.absent(),
    this.phone = const Value.absent(),
    this.alternatePhone = const Value.absent(),
    this.email = const Value.absent(),
    this.gstin = const Value.absent(),
    this.billingAddress = const Value.absent(),
    this.shippingAddress = const Value.absent(),
    this.city = const Value.absent(),
    this.state = const Value.absent(),
    this.pinCode = const Value.absent(),
    this.country = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalCustomersCompanion.insert({
    required String id,
    required String businessId,
    required String customerType,
    required String name,
    this.companyName = const Value.absent(),
    this.phone = const Value.absent(),
    this.alternatePhone = const Value.absent(),
    this.email = const Value.absent(),
    this.gstin = const Value.absent(),
    this.billingAddress = const Value.absent(),
    this.shippingAddress = const Value.absent(),
    this.city = const Value.absent(),
    this.state = const Value.absent(),
    this.pinCode = const Value.absent(),
    this.country = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        businessId = Value(businessId),
        customerType = Value(customerType),
        name = Value(name),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<LocalCustomer> custom({
    Expression<String>? id,
    Expression<String>? businessId,
    Expression<String>? customerType,
    Expression<String>? name,
    Expression<String>? companyName,
    Expression<String>? phone,
    Expression<String>? alternatePhone,
    Expression<String>? email,
    Expression<String>? gstin,
    Expression<String>? billingAddress,
    Expression<String>? shippingAddress,
    Expression<String>? city,
    Expression<String>? state,
    Expression<String>? pinCode,
    Expression<String>? country,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (businessId != null) 'business_id': businessId,
      if (customerType != null) 'customer_type': customerType,
      if (name != null) 'name': name,
      if (companyName != null) 'company_name': companyName,
      if (phone != null) 'phone': phone,
      if (alternatePhone != null) 'alternate_phone': alternatePhone,
      if (email != null) 'email': email,
      if (gstin != null) 'gstin': gstin,
      if (billingAddress != null) 'billing_address': billingAddress,
      if (shippingAddress != null) 'shipping_address': shippingAddress,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (pinCode != null) 'pin_code': pinCode,
      if (country != null) 'country': country,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalCustomersCompanion copyWith(
      {Value<String>? id,
      Value<String>? businessId,
      Value<String>? customerType,
      Value<String>? name,
      Value<String?>? companyName,
      Value<String?>? phone,
      Value<String?>? alternatePhone,
      Value<String?>? email,
      Value<String?>? gstin,
      Value<String?>? billingAddress,
      Value<String?>? shippingAddress,
      Value<String?>? city,
      Value<String?>? state,
      Value<String?>? pinCode,
      Value<String>? country,
      Value<String?>? notes,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return LocalCustomersCompanion(
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      customerType: customerType ?? this.customerType,
      name: name ?? this.name,
      companyName: companyName ?? this.companyName,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      email: email ?? this.email,
      gstin: gstin ?? this.gstin,
      billingAddress: billingAddress ?? this.billingAddress,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      country: country ?? this.country,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (businessId.present) {
      map['business_id'] = Variable<String>(businessId.value);
    }
    if (customerType.present) {
      map['customer_type'] = Variable<String>(customerType.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (alternatePhone.present) {
      map['alternate_phone'] = Variable<String>(alternatePhone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (gstin.present) {
      map['gstin'] = Variable<String>(gstin.value);
    }
    if (billingAddress.present) {
      map['billing_address'] = Variable<String>(billingAddress.value);
    }
    if (shippingAddress.present) {
      map['shipping_address'] = Variable<String>(shippingAddress.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (pinCode.present) {
      map['pin_code'] = Variable<String>(pinCode.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalCustomersCompanion(')
          ..write('id: $id, ')
          ..write('businessId: $businessId, ')
          ..write('customerType: $customerType, ')
          ..write('name: $name, ')
          ..write('companyName: $companyName, ')
          ..write('phone: $phone, ')
          ..write('alternatePhone: $alternatePhone, ')
          ..write('email: $email, ')
          ..write('gstin: $gstin, ')
          ..write('billingAddress: $billingAddress, ')
          ..write('shippingAddress: $shippingAddress, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('pinCode: $pinCode, ')
          ..write('country: $country, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalCatalogItemsTable extends LocalCatalogItems
    with TableInfo<$LocalCatalogItemsTable, LocalCatalogItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalCatalogItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _businessIdMeta =
      const VerificationMeta('businessId');
  @override
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
      'business_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _itemTypeMeta =
      const VerificationMeta('itemType');
  @override
  late final GeneratedColumn<String> itemType = GeneratedColumn<String>(
      'item_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _skuMeta = const VerificationMeta('sku');
  @override
  late final GeneratedColumn<String> sku = GeneratedColumn<String>(
      'sku', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('piece'));
  static const VerificationMeta _sellingPricePaiseMeta =
      const VerificationMeta('sellingPricePaise');
  @override
  late final GeneratedColumn<int> sellingPricePaise = GeneratedColumn<int>(
      'selling_price_paise', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hsnCodeMeta =
      const VerificationMeta('hsnCode');
  @override
  late final GeneratedColumn<String> hsnCode = GeneratedColumn<String>(
      'hsn_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sacCodeMeta =
      const VerificationMeta('sacCode');
  @override
  late final GeneratedColumn<String> sacCode = GeneratedColumn<String>(
      'sac_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        businessId,
        itemType,
        name,
        description,
        sku,
        category,
        unit,
        sellingPricePaise,
        hsnCode,
        sacCode,
        isActive,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_catalog_items';
  @override
  VerificationContext validateIntegrity(Insertable<LocalCatalogItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('business_id')) {
      context.handle(
          _businessIdMeta,
          businessId.isAcceptableOrUnknown(
              data['business_id']!, _businessIdMeta));
    } else if (isInserting) {
      context.missing(_businessIdMeta);
    }
    if (data.containsKey('item_type')) {
      context.handle(_itemTypeMeta,
          itemType.isAcceptableOrUnknown(data['item_type']!, _itemTypeMeta));
    } else if (isInserting) {
      context.missing(_itemTypeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('sku')) {
      context.handle(
          _skuMeta, sku.isAcceptableOrUnknown(data['sku']!, _skuMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    }
    if (data.containsKey('selling_price_paise')) {
      context.handle(
          _sellingPricePaiseMeta,
          sellingPricePaise.isAcceptableOrUnknown(
              data['selling_price_paise']!, _sellingPricePaiseMeta));
    } else if (isInserting) {
      context.missing(_sellingPricePaiseMeta);
    }
    if (data.containsKey('hsn_code')) {
      context.handle(_hsnCodeMeta,
          hsnCode.isAcceptableOrUnknown(data['hsn_code']!, _hsnCodeMeta));
    }
    if (data.containsKey('sac_code')) {
      context.handle(_sacCodeMeta,
          sacCode.isAcceptableOrUnknown(data['sac_code']!, _sacCodeMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalCatalogItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalCatalogItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      businessId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}business_id'])!,
      itemType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_type'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      sku: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sku']),
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category']),
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      sellingPricePaise: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}selling_price_paise'])!,
      hsnCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hsn_code']),
      sacCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sac_code']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $LocalCatalogItemsTable createAlias(String alias) {
    return $LocalCatalogItemsTable(attachedDatabase, alias);
  }
}

class LocalCatalogItem extends DataClass
    implements Insertable<LocalCatalogItem> {
  final String id;
  final String businessId;
  final String itemType;
  final String name;
  final String? description;
  final String? sku;
  final String? category;
  final String unit;
  final int sellingPricePaise;
  final String? hsnCode;
  final String? sacCode;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalCatalogItem(
      {required this.id,
      required this.businessId,
      required this.itemType,
      required this.name,
      this.description,
      this.sku,
      this.category,
      required this.unit,
      required this.sellingPricePaise,
      this.hsnCode,
      this.sacCode,
      required this.isActive,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['business_id'] = Variable<String>(businessId);
    map['item_type'] = Variable<String>(itemType);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || sku != null) {
      map['sku'] = Variable<String>(sku);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    map['unit'] = Variable<String>(unit);
    map['selling_price_paise'] = Variable<int>(sellingPricePaise);
    if (!nullToAbsent || hsnCode != null) {
      map['hsn_code'] = Variable<String>(hsnCode);
    }
    if (!nullToAbsent || sacCode != null) {
      map['sac_code'] = Variable<String>(sacCode);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalCatalogItemsCompanion toCompanion(bool nullToAbsent) {
    return LocalCatalogItemsCompanion(
      id: Value(id),
      businessId: Value(businessId),
      itemType: Value(itemType),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      sku: sku == null && nullToAbsent ? const Value.absent() : Value(sku),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      unit: Value(unit),
      sellingPricePaise: Value(sellingPricePaise),
      hsnCode: hsnCode == null && nullToAbsent
          ? const Value.absent()
          : Value(hsnCode),
      sacCode: sacCode == null && nullToAbsent
          ? const Value.absent()
          : Value(sacCode),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalCatalogItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalCatalogItem(
      id: serializer.fromJson<String>(json['id']),
      businessId: serializer.fromJson<String>(json['businessId']),
      itemType: serializer.fromJson<String>(json['itemType']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      sku: serializer.fromJson<String?>(json['sku']),
      category: serializer.fromJson<String?>(json['category']),
      unit: serializer.fromJson<String>(json['unit']),
      sellingPricePaise: serializer.fromJson<int>(json['sellingPricePaise']),
      hsnCode: serializer.fromJson<String?>(json['hsnCode']),
      sacCode: serializer.fromJson<String?>(json['sacCode']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'businessId': serializer.toJson<String>(businessId),
      'itemType': serializer.toJson<String>(itemType),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'sku': serializer.toJson<String?>(sku),
      'category': serializer.toJson<String?>(category),
      'unit': serializer.toJson<String>(unit),
      'sellingPricePaise': serializer.toJson<int>(sellingPricePaise),
      'hsnCode': serializer.toJson<String?>(hsnCode),
      'sacCode': serializer.toJson<String?>(sacCode),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalCatalogItem copyWith(
          {String? id,
          String? businessId,
          String? itemType,
          String? name,
          Value<String?> description = const Value.absent(),
          Value<String?> sku = const Value.absent(),
          Value<String?> category = const Value.absent(),
          String? unit,
          int? sellingPricePaise,
          Value<String?> hsnCode = const Value.absent(),
          Value<String?> sacCode = const Value.absent(),
          bool? isActive,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      LocalCatalogItem(
        id: id ?? this.id,
        businessId: businessId ?? this.businessId,
        itemType: itemType ?? this.itemType,
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
        sku: sku.present ? sku.value : this.sku,
        category: category.present ? category.value : this.category,
        unit: unit ?? this.unit,
        sellingPricePaise: sellingPricePaise ?? this.sellingPricePaise,
        hsnCode: hsnCode.present ? hsnCode.value : this.hsnCode,
        sacCode: sacCode.present ? sacCode.value : this.sacCode,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  LocalCatalogItem copyWithCompanion(LocalCatalogItemsCompanion data) {
    return LocalCatalogItem(
      id: data.id.present ? data.id.value : this.id,
      businessId:
          data.businessId.present ? data.businessId.value : this.businessId,
      itemType: data.itemType.present ? data.itemType.value : this.itemType,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      sku: data.sku.present ? data.sku.value : this.sku,
      category: data.category.present ? data.category.value : this.category,
      unit: data.unit.present ? data.unit.value : this.unit,
      sellingPricePaise: data.sellingPricePaise.present
          ? data.sellingPricePaise.value
          : this.sellingPricePaise,
      hsnCode: data.hsnCode.present ? data.hsnCode.value : this.hsnCode,
      sacCode: data.sacCode.present ? data.sacCode.value : this.sacCode,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalCatalogItem(')
          ..write('id: $id, ')
          ..write('businessId: $businessId, ')
          ..write('itemType: $itemType, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('sku: $sku, ')
          ..write('category: $category, ')
          ..write('unit: $unit, ')
          ..write('sellingPricePaise: $sellingPricePaise, ')
          ..write('hsnCode: $hsnCode, ')
          ..write('sacCode: $sacCode, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      businessId,
      itemType,
      name,
      description,
      sku,
      category,
      unit,
      sellingPricePaise,
      hsnCode,
      sacCode,
      isActive,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalCatalogItem &&
          other.id == this.id &&
          other.businessId == this.businessId &&
          other.itemType == this.itemType &&
          other.name == this.name &&
          other.description == this.description &&
          other.sku == this.sku &&
          other.category == this.category &&
          other.unit == this.unit &&
          other.sellingPricePaise == this.sellingPricePaise &&
          other.hsnCode == this.hsnCode &&
          other.sacCode == this.sacCode &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalCatalogItemsCompanion extends UpdateCompanion<LocalCatalogItem> {
  final Value<String> id;
  final Value<String> businessId;
  final Value<String> itemType;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> sku;
  final Value<String?> category;
  final Value<String> unit;
  final Value<int> sellingPricePaise;
  final Value<String?> hsnCode;
  final Value<String?> sacCode;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalCatalogItemsCompanion({
    this.id = const Value.absent(),
    this.businessId = const Value.absent(),
    this.itemType = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.sku = const Value.absent(),
    this.category = const Value.absent(),
    this.unit = const Value.absent(),
    this.sellingPricePaise = const Value.absent(),
    this.hsnCode = const Value.absent(),
    this.sacCode = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalCatalogItemsCompanion.insert({
    required String id,
    required String businessId,
    required String itemType,
    required String name,
    this.description = const Value.absent(),
    this.sku = const Value.absent(),
    this.category = const Value.absent(),
    this.unit = const Value.absent(),
    required int sellingPricePaise,
    this.hsnCode = const Value.absent(),
    this.sacCode = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        businessId = Value(businessId),
        itemType = Value(itemType),
        name = Value(name),
        sellingPricePaise = Value(sellingPricePaise),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<LocalCatalogItem> custom({
    Expression<String>? id,
    Expression<String>? businessId,
    Expression<String>? itemType,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? sku,
    Expression<String>? category,
    Expression<String>? unit,
    Expression<int>? sellingPricePaise,
    Expression<String>? hsnCode,
    Expression<String>? sacCode,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (businessId != null) 'business_id': businessId,
      if (itemType != null) 'item_type': itemType,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (sku != null) 'sku': sku,
      if (category != null) 'category': category,
      if (unit != null) 'unit': unit,
      if (sellingPricePaise != null) 'selling_price_paise': sellingPricePaise,
      if (hsnCode != null) 'hsn_code': hsnCode,
      if (sacCode != null) 'sac_code': sacCode,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalCatalogItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? businessId,
      Value<String>? itemType,
      Value<String>? name,
      Value<String?>? description,
      Value<String?>? sku,
      Value<String?>? category,
      Value<String>? unit,
      Value<int>? sellingPricePaise,
      Value<String?>? hsnCode,
      Value<String?>? sacCode,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return LocalCatalogItemsCompanion(
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      itemType: itemType ?? this.itemType,
      name: name ?? this.name,
      description: description ?? this.description,
      sku: sku ?? this.sku,
      category: category ?? this.category,
      unit: unit ?? this.unit,
      sellingPricePaise: sellingPricePaise ?? this.sellingPricePaise,
      hsnCode: hsnCode ?? this.hsnCode,
      sacCode: sacCode ?? this.sacCode,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (businessId.present) {
      map['business_id'] = Variable<String>(businessId.value);
    }
    if (itemType.present) {
      map['item_type'] = Variable<String>(itemType.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (sku.present) {
      map['sku'] = Variable<String>(sku.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (sellingPricePaise.present) {
      map['selling_price_paise'] = Variable<int>(sellingPricePaise.value);
    }
    if (hsnCode.present) {
      map['hsn_code'] = Variable<String>(hsnCode.value);
    }
    if (sacCode.present) {
      map['sac_code'] = Variable<String>(sacCode.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalCatalogItemsCompanion(')
          ..write('id: $id, ')
          ..write('businessId: $businessId, ')
          ..write('itemType: $itemType, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('sku: $sku, ')
          ..write('category: $category, ')
          ..write('unit: $unit, ')
          ..write('sellingPricePaise: $sellingPricePaise, ')
          ..write('hsnCode: $hsnCode, ')
          ..write('sacCode: $sacCode, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalDeviceInfosTable extends LocalDeviceInfos
    with TableInfo<$LocalDeviceInfosTable, LocalDeviceInfo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDeviceInfosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deviceUuidMeta =
      const VerificationMeta('deviceUuid');
  @override
  late final GeneratedColumn<String> deviceUuid = GeneratedColumn<String>(
      'device_uuid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deviceNameMeta =
      const VerificationMeta('deviceName');
  @override
  late final GeneratedColumn<String> deviceName = GeneratedColumn<String>(
      'device_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _platformMeta =
      const VerificationMeta('platform');
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
      'platform', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _appVersionMeta =
      const VerificationMeta('appVersion');
  @override
  late final GeneratedColumn<String> appVersion = GeneratedColumn<String>(
      'app_version', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lastSeenAtMeta =
      const VerificationMeta('lastSeenAt');
  @override
  late final GeneratedColumn<DateTime> lastSeenAt = GeneratedColumn<DateTime>(
      'last_seen_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, deviceUuid, deviceName, platform, appVersion, createdAt, lastSeenAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_device_infos';
  @override
  VerificationContext validateIntegrity(Insertable<LocalDeviceInfo> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('device_uuid')) {
      context.handle(
          _deviceUuidMeta,
          deviceUuid.isAcceptableOrUnknown(
              data['device_uuid']!, _deviceUuidMeta));
    } else if (isInserting) {
      context.missing(_deviceUuidMeta);
    }
    if (data.containsKey('device_name')) {
      context.handle(
          _deviceNameMeta,
          deviceName.isAcceptableOrUnknown(
              data['device_name']!, _deviceNameMeta));
    } else if (isInserting) {
      context.missing(_deviceNameMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(_platformMeta,
          platform.isAcceptableOrUnknown(data['platform']!, _platformMeta));
    } else if (isInserting) {
      context.missing(_platformMeta);
    }
    if (data.containsKey('app_version')) {
      context.handle(
          _appVersionMeta,
          appVersion.isAcceptableOrUnknown(
              data['app_version']!, _appVersionMeta));
    } else if (isInserting) {
      context.missing(_appVersionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
          _lastSeenAtMeta,
          lastSeenAt.isAcceptableOrUnknown(
              data['last_seen_at']!, _lastSeenAtMeta));
    } else if (isInserting) {
      context.missing(_lastSeenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalDeviceInfo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalDeviceInfo(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      deviceUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_uuid'])!,
      deviceName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_name'])!,
      platform: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}platform'])!,
      appVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}app_version'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      lastSeenAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_seen_at'])!,
    );
  }

  @override
  $LocalDeviceInfosTable createAlias(String alias) {
    return $LocalDeviceInfosTable(attachedDatabase, alias);
  }
}

class LocalDeviceInfo extends DataClass implements Insertable<LocalDeviceInfo> {
  final String id;
  final String deviceUuid;
  final String deviceName;
  final String platform;
  final String appVersion;
  final DateTime createdAt;
  final DateTime lastSeenAt;
  const LocalDeviceInfo(
      {required this.id,
      required this.deviceUuid,
      required this.deviceName,
      required this.platform,
      required this.appVersion,
      required this.createdAt,
      required this.lastSeenAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['device_uuid'] = Variable<String>(deviceUuid);
    map['device_name'] = Variable<String>(deviceName);
    map['platform'] = Variable<String>(platform);
    map['app_version'] = Variable<String>(appVersion);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['last_seen_at'] = Variable<DateTime>(lastSeenAt);
    return map;
  }

  LocalDeviceInfosCompanion toCompanion(bool nullToAbsent) {
    return LocalDeviceInfosCompanion(
      id: Value(id),
      deviceUuid: Value(deviceUuid),
      deviceName: Value(deviceName),
      platform: Value(platform),
      appVersion: Value(appVersion),
      createdAt: Value(createdAt),
      lastSeenAt: Value(lastSeenAt),
    );
  }

  factory LocalDeviceInfo.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalDeviceInfo(
      id: serializer.fromJson<String>(json['id']),
      deviceUuid: serializer.fromJson<String>(json['deviceUuid']),
      deviceName: serializer.fromJson<String>(json['deviceName']),
      platform: serializer.fromJson<String>(json['platform']),
      appVersion: serializer.fromJson<String>(json['appVersion']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastSeenAt: serializer.fromJson<DateTime>(json['lastSeenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'deviceUuid': serializer.toJson<String>(deviceUuid),
      'deviceName': serializer.toJson<String>(deviceName),
      'platform': serializer.toJson<String>(platform),
      'appVersion': serializer.toJson<String>(appVersion),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastSeenAt': serializer.toJson<DateTime>(lastSeenAt),
    };
  }

  LocalDeviceInfo copyWith(
          {String? id,
          String? deviceUuid,
          String? deviceName,
          String? platform,
          String? appVersion,
          DateTime? createdAt,
          DateTime? lastSeenAt}) =>
      LocalDeviceInfo(
        id: id ?? this.id,
        deviceUuid: deviceUuid ?? this.deviceUuid,
        deviceName: deviceName ?? this.deviceName,
        platform: platform ?? this.platform,
        appVersion: appVersion ?? this.appVersion,
        createdAt: createdAt ?? this.createdAt,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      );
  LocalDeviceInfo copyWithCompanion(LocalDeviceInfosCompanion data) {
    return LocalDeviceInfo(
      id: data.id.present ? data.id.value : this.id,
      deviceUuid:
          data.deviceUuid.present ? data.deviceUuid.value : this.deviceUuid,
      deviceName:
          data.deviceName.present ? data.deviceName.value : this.deviceName,
      platform: data.platform.present ? data.platform.value : this.platform,
      appVersion:
          data.appVersion.present ? data.appVersion.value : this.appVersion,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastSeenAt:
          data.lastSeenAt.present ? data.lastSeenAt.value : this.lastSeenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalDeviceInfo(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('deviceName: $deviceName, ')
          ..write('platform: $platform, ')
          ..write('appVersion: $appVersion, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, deviceUuid, deviceName, platform, appVersion, createdAt, lastSeenAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalDeviceInfo &&
          other.id == this.id &&
          other.deviceUuid == this.deviceUuid &&
          other.deviceName == this.deviceName &&
          other.platform == this.platform &&
          other.appVersion == this.appVersion &&
          other.createdAt == this.createdAt &&
          other.lastSeenAt == this.lastSeenAt);
}

class LocalDeviceInfosCompanion extends UpdateCompanion<LocalDeviceInfo> {
  final Value<String> id;
  final Value<String> deviceUuid;
  final Value<String> deviceName;
  final Value<String> platform;
  final Value<String> appVersion;
  final Value<DateTime> createdAt;
  final Value<DateTime> lastSeenAt;
  final Value<int> rowid;
  const LocalDeviceInfosCompanion({
    this.id = const Value.absent(),
    this.deviceUuid = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.platform = const Value.absent(),
    this.appVersion = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDeviceInfosCompanion.insert({
    required String id,
    required String deviceUuid,
    required String deviceName,
    required String platform,
    required String appVersion,
    required DateTime createdAt,
    required DateTime lastSeenAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        deviceUuid = Value(deviceUuid),
        deviceName = Value(deviceName),
        platform = Value(platform),
        appVersion = Value(appVersion),
        createdAt = Value(createdAt),
        lastSeenAt = Value(lastSeenAt);
  static Insertable<LocalDeviceInfo> custom({
    Expression<String>? id,
    Expression<String>? deviceUuid,
    Expression<String>? deviceName,
    Expression<String>? platform,
    Expression<String>? appVersion,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastSeenAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceUuid != null) 'device_uuid': deviceUuid,
      if (deviceName != null) 'device_name': deviceName,
      if (platform != null) 'platform': platform,
      if (appVersion != null) 'app_version': appVersion,
      if (createdAt != null) 'created_at': createdAt,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDeviceInfosCompanion copyWith(
      {Value<String>? id,
      Value<String>? deviceUuid,
      Value<String>? deviceName,
      Value<String>? platform,
      Value<String>? appVersion,
      Value<DateTime>? createdAt,
      Value<DateTime>? lastSeenAt,
      Value<int>? rowid}) {
    return LocalDeviceInfosCompanion(
      id: id ?? this.id,
      deviceUuid: deviceUuid ?? this.deviceUuid,
      deviceName: deviceName ?? this.deviceName,
      platform: platform ?? this.platform,
      appVersion: appVersion ?? this.appVersion,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (deviceUuid.present) {
      map['device_uuid'] = Variable<String>(deviceUuid.value);
    }
    if (deviceName.present) {
      map['device_name'] = Variable<String>(deviceName.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (appVersion.present) {
      map['app_version'] = Variable<String>(appVersion.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDeviceInfosCompanion(')
          ..write('id: $id, ')
          ..write('deviceUuid: $deviceUuid, ')
          ..write('deviceName: $deviceName, ')
          ..write('platform: $platform, ')
          ..write('appVersion: $appVersion, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalAuthSessionsTable extends LocalAuthSessions
    with TableInfo<$LocalAuthSessionsTable, LocalAuthSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalAuthSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _hasBusinessProfileMeta =
      const VerificationMeta('hasBusinessProfile');
  @override
  late final GeneratedColumn<bool> hasBusinessProfile = GeneratedColumn<bool>(
      'has_business_profile', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_business_profile" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [userId, email, fullName, phone, hasBusinessProfile, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_auth_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<LocalAuthSession> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('has_business_profile')) {
      context.handle(
          _hasBusinessProfileMeta,
          hasBusinessProfile.isAcceptableOrUnknown(
              data['has_business_profile']!, _hasBusinessProfileMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  LocalAuthSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalAuthSession(
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone']),
      hasBusinessProfile: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}has_business_profile'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $LocalAuthSessionsTable createAlias(String alias) {
    return $LocalAuthSessionsTable(attachedDatabase, alias);
  }
}

class LocalAuthSession extends DataClass
    implements Insertable<LocalAuthSession> {
  final String userId;
  final String email;
  final String fullName;
  final String? phone;
  final bool hasBusinessProfile;
  final DateTime updatedAt;
  const LocalAuthSession(
      {required this.userId,
      required this.email,
      required this.fullName,
      this.phone,
      required this.hasBusinessProfile,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['email'] = Variable<String>(email);
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['has_business_profile'] = Variable<bool>(hasBusinessProfile);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalAuthSessionsCompanion toCompanion(bool nullToAbsent) {
    return LocalAuthSessionsCompanion(
      userId: Value(userId),
      email: Value(email),
      fullName: Value(fullName),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      hasBusinessProfile: Value(hasBusinessProfile),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalAuthSession.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalAuthSession(
      userId: serializer.fromJson<String>(json['userId']),
      email: serializer.fromJson<String>(json['email']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String?>(json['phone']),
      hasBusinessProfile: serializer.fromJson<bool>(json['hasBusinessProfile']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'email': serializer.toJson<String>(email),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String?>(phone),
      'hasBusinessProfile': serializer.toJson<bool>(hasBusinessProfile),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalAuthSession copyWith(
          {String? userId,
          String? email,
          String? fullName,
          Value<String?> phone = const Value.absent(),
          bool? hasBusinessProfile,
          DateTime? updatedAt}) =>
      LocalAuthSession(
        userId: userId ?? this.userId,
        email: email ?? this.email,
        fullName: fullName ?? this.fullName,
        phone: phone.present ? phone.value : this.phone,
        hasBusinessProfile: hasBusinessProfile ?? this.hasBusinessProfile,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  LocalAuthSession copyWithCompanion(LocalAuthSessionsCompanion data) {
    return LocalAuthSession(
      userId: data.userId.present ? data.userId.value : this.userId,
      email: data.email.present ? data.email.value : this.email,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      hasBusinessProfile: data.hasBusinessProfile.present
          ? data.hasBusinessProfile.value
          : this.hasBusinessProfile,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalAuthSession(')
          ..write('userId: $userId, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('hasBusinessProfile: $hasBusinessProfile, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      userId, email, fullName, phone, hasBusinessProfile, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalAuthSession &&
          other.userId == this.userId &&
          other.email == this.email &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.hasBusinessProfile == this.hasBusinessProfile &&
          other.updatedAt == this.updatedAt);
}

class LocalAuthSessionsCompanion extends UpdateCompanion<LocalAuthSession> {
  final Value<String> userId;
  final Value<String> email;
  final Value<String> fullName;
  final Value<String?> phone;
  final Value<bool> hasBusinessProfile;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalAuthSessionsCompanion({
    this.userId = const Value.absent(),
    this.email = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.hasBusinessProfile = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalAuthSessionsCompanion.insert({
    required String userId,
    required String email,
    required String fullName,
    this.phone = const Value.absent(),
    this.hasBusinessProfile = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : userId = Value(userId),
        email = Value(email),
        fullName = Value(fullName),
        updatedAt = Value(updatedAt);
  static Insertable<LocalAuthSession> custom({
    Expression<String>? userId,
    Expression<String>? email,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<bool>? hasBusinessProfile,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (email != null) 'email': email,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (hasBusinessProfile != null)
        'has_business_profile': hasBusinessProfile,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalAuthSessionsCompanion copyWith(
      {Value<String>? userId,
      Value<String>? email,
      Value<String>? fullName,
      Value<String?>? phone,
      Value<bool>? hasBusinessProfile,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return LocalAuthSessionsCompanion(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      hasBusinessProfile: hasBusinessProfile ?? this.hasBusinessProfile,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (hasBusinessProfile.present) {
      map['has_business_profile'] = Variable<bool>(hasBusinessProfile.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalAuthSessionsCompanion(')
          ..write('userId: $userId, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('hasBusinessProfile: $hasBusinessProfile, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTable extends AppPreferences
    with TableInfo<$AppPreferencesTable, AppPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences';
  @override
  VerificationContext validateIntegrity(Insertable<AppPreference> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreference(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AppPreferencesTable createAlias(String alias) {
    return $AppPreferencesTable(attachedDatabase, alias);
  }
}

class AppPreference extends DataClass implements Insertable<AppPreference> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const AppPreference(
      {required this.key, required this.value, required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppPreferencesCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppPreference.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreference(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppPreference copyWith({String? key, String? value, DateTime? updatedAt}) =>
      AppPreference(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AppPreference copyWithCompanion(AppPreferencesCompanion data) {
    return AppPreference(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreference(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreference &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppPreferencesCompanion extends UpdateCompanion<AppPreference> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppPreferencesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppPreferencesCompanion.insert({
    required String key,
    required String value,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value),
        updatedAt = Value(updatedAt);
  static Insertable<AppPreference> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppPreferencesCompanion copyWith(
      {Value<String>? key,
      Value<String>? value,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return AppPreferencesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SchemaRecordsTable extends SchemaRecords
    with TableInfo<$SchemaRecordsTable, SchemaRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchemaRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _appliedAtMeta =
      const VerificationMeta('appliedAt');
  @override
  late final GeneratedColumn<DateTime> appliedAt = GeneratedColumn<DateTime>(
      'applied_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [version, description, appliedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schema_records';
  @override
  VerificationContext validateIntegrity(Insertable<SchemaRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('applied_at')) {
      context.handle(_appliedAtMeta,
          appliedAt.isAcceptableOrUnknown(data['applied_at']!, _appliedAtMeta));
    } else if (isInserting) {
      context.missing(_appliedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {version};
  @override
  SchemaRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SchemaRecord(
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      appliedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}applied_at'])!,
    );
  }

  @override
  $SchemaRecordsTable createAlias(String alias) {
    return $SchemaRecordsTable(attachedDatabase, alias);
  }
}

class SchemaRecord extends DataClass implements Insertable<SchemaRecord> {
  final int version;
  final String description;
  final DateTime appliedAt;
  const SchemaRecord(
      {required this.version,
      required this.description,
      required this.appliedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['version'] = Variable<int>(version);
    map['description'] = Variable<String>(description);
    map['applied_at'] = Variable<DateTime>(appliedAt);
    return map;
  }

  SchemaRecordsCompanion toCompanion(bool nullToAbsent) {
    return SchemaRecordsCompanion(
      version: Value(version),
      description: Value(description),
      appliedAt: Value(appliedAt),
    );
  }

  factory SchemaRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SchemaRecord(
      version: serializer.fromJson<int>(json['version']),
      description: serializer.fromJson<String>(json['description']),
      appliedAt: serializer.fromJson<DateTime>(json['appliedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'version': serializer.toJson<int>(version),
      'description': serializer.toJson<String>(description),
      'appliedAt': serializer.toJson<DateTime>(appliedAt),
    };
  }

  SchemaRecord copyWith(
          {int? version, String? description, DateTime? appliedAt}) =>
      SchemaRecord(
        version: version ?? this.version,
        description: description ?? this.description,
        appliedAt: appliedAt ?? this.appliedAt,
      );
  SchemaRecord copyWithCompanion(SchemaRecordsCompanion data) {
    return SchemaRecord(
      version: data.version.present ? data.version.value : this.version,
      description:
          data.description.present ? data.description.value : this.description,
      appliedAt: data.appliedAt.present ? data.appliedAt.value : this.appliedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SchemaRecord(')
          ..write('version: $version, ')
          ..write('description: $description, ')
          ..write('appliedAt: $appliedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(version, description, appliedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SchemaRecord &&
          other.version == this.version &&
          other.description == this.description &&
          other.appliedAt == this.appliedAt);
}

class SchemaRecordsCompanion extends UpdateCompanion<SchemaRecord> {
  final Value<int> version;
  final Value<String> description;
  final Value<DateTime> appliedAt;
  const SchemaRecordsCompanion({
    this.version = const Value.absent(),
    this.description = const Value.absent(),
    this.appliedAt = const Value.absent(),
  });
  SchemaRecordsCompanion.insert({
    this.version = const Value.absent(),
    required String description,
    required DateTime appliedAt,
  })  : description = Value(description),
        appliedAt = Value(appliedAt);
  static Insertable<SchemaRecord> custom({
    Expression<int>? version,
    Expression<String>? description,
    Expression<DateTime>? appliedAt,
  }) {
    return RawValuesInsertable({
      if (version != null) 'version': version,
      if (description != null) 'description': description,
      if (appliedAt != null) 'applied_at': appliedAt,
    });
  }

  SchemaRecordsCompanion copyWith(
      {Value<int>? version,
      Value<String>? description,
      Value<DateTime>? appliedAt}) {
    return SchemaRecordsCompanion(
      version: version ?? this.version,
      description: description ?? this.description,
      appliedAt: appliedAt ?? this.appliedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (appliedAt.present) {
      map['applied_at'] = Variable<DateTime>(appliedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchemaRecordsCompanion(')
          ..write('version: $version, ')
          ..write('description: $description, ')
          ..write('appliedAt: $appliedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalBusinessProfilesTable localBusinessProfiles =
      $LocalBusinessProfilesTable(this);
  late final $LocalCustomersTable localCustomers = $LocalCustomersTable(this);
  late final $LocalCatalogItemsTable localCatalogItems =
      $LocalCatalogItemsTable(this);
  late final $LocalDeviceInfosTable localDeviceInfos =
      $LocalDeviceInfosTable(this);
  late final $LocalAuthSessionsTable localAuthSessions =
      $LocalAuthSessionsTable(this);
  late final $AppPreferencesTable appPreferences = $AppPreferencesTable(this);
  late final $SchemaRecordsTable schemaRecords = $SchemaRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        localBusinessProfiles,
        localCustomers,
        localCatalogItems,
        localDeviceInfos,
        localAuthSessions,
        appPreferences,
        schemaRecords
      ];
}

typedef $$LocalBusinessProfilesTableCreateCompanionBuilder
    = LocalBusinessProfilesCompanion Function({
  required String id,
  required String ownerId,
  required String businessName,
  Value<String?> legalName,
  required String ownerName,
  required String phone,
  Value<String?> alternatePhone,
  required String email,
  Value<String?> businessType,
  Value<String?> description,
  Value<String?> logoPath,
  required String address,
  Value<String?> addressLine1,
  Value<String?> addressLine2,
  Value<String?> city,
  Value<String?> state,
  Value<String?> pinCode,
  Value<String> country,
  Value<bool> isGstRegistered,
  Value<String?> gstin,
  Value<String?> gstRegistrationType,
  Value<String?> bankName,
  Value<String?> bankAccountHolder,
  Value<String?> bankAccountNumber,
  Value<String?> bankIfscCode,
  Value<String?> bankBranchName,
  Value<String?> upiId,
  Value<String?> upiDisplayName,
  Value<String?> invoiceFooterText,
  Value<String?> signaturePath,
  Value<String?> additionalNotes,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<bool> isPendingSync,
  Value<int> rowid,
});
typedef $$LocalBusinessProfilesTableUpdateCompanionBuilder
    = LocalBusinessProfilesCompanion Function({
  Value<String> id,
  Value<String> ownerId,
  Value<String> businessName,
  Value<String?> legalName,
  Value<String> ownerName,
  Value<String> phone,
  Value<String?> alternatePhone,
  Value<String> email,
  Value<String?> businessType,
  Value<String?> description,
  Value<String?> logoPath,
  Value<String> address,
  Value<String?> addressLine1,
  Value<String?> addressLine2,
  Value<String?> city,
  Value<String?> state,
  Value<String?> pinCode,
  Value<String> country,
  Value<bool> isGstRegistered,
  Value<String?> gstin,
  Value<String?> gstRegistrationType,
  Value<String?> bankName,
  Value<String?> bankAccountHolder,
  Value<String?> bankAccountNumber,
  Value<String?> bankIfscCode,
  Value<String?> bankBranchName,
  Value<String?> upiId,
  Value<String?> upiDisplayName,
  Value<String?> invoiceFooterText,
  Value<String?> signaturePath,
  Value<String?> additionalNotes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<bool> isPendingSync,
  Value<int> rowid,
});

class $$LocalBusinessProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalBusinessProfilesTable> {
  $$LocalBusinessProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ownerId => $composableBuilder(
      column: $table.ownerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessName => $composableBuilder(
      column: $table.businessName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get legalName => $composableBuilder(
      column: $table.legalName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ownerName => $composableBuilder(
      column: $table.ownerName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alternatePhone => $composableBuilder(
      column: $table.alternatePhone,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessType => $composableBuilder(
      column: $table.businessType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get addressLine1 => $composableBuilder(
      column: $table.addressLine1, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get addressLine2 => $composableBuilder(
      column: $table.addressLine2, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinCode => $composableBuilder(
      column: $table.pinCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isGstRegistered => $composableBuilder(
      column: $table.isGstRegistered,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gstin => $composableBuilder(
      column: $table.gstin, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gstRegistrationType => $composableBuilder(
      column: $table.gstRegistrationType,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankName => $composableBuilder(
      column: $table.bankName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankAccountHolder => $composableBuilder(
      column: $table.bankAccountHolder,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankAccountNumber => $composableBuilder(
      column: $table.bankAccountNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankIfscCode => $composableBuilder(
      column: $table.bankIfscCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankBranchName => $composableBuilder(
      column: $table.bankBranchName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get upiId => $composableBuilder(
      column: $table.upiId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get upiDisplayName => $composableBuilder(
      column: $table.upiDisplayName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get invoiceFooterText => $composableBuilder(
      column: $table.invoiceFooterText,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get signaturePath => $composableBuilder(
      column: $table.signaturePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get additionalNotes => $composableBuilder(
      column: $table.additionalNotes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPendingSync => $composableBuilder(
      column: $table.isPendingSync, builder: (column) => ColumnFilters(column));
}

class $$LocalBusinessProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalBusinessProfilesTable> {
  $$LocalBusinessProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ownerId => $composableBuilder(
      column: $table.ownerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessName => $composableBuilder(
      column: $table.businessName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get legalName => $composableBuilder(
      column: $table.legalName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ownerName => $composableBuilder(
      column: $table.ownerName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alternatePhone => $composableBuilder(
      column: $table.alternatePhone,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessType => $composableBuilder(
      column: $table.businessType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get addressLine1 => $composableBuilder(
      column: $table.addressLine1,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get addressLine2 => $composableBuilder(
      column: $table.addressLine2,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinCode => $composableBuilder(
      column: $table.pinCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isGstRegistered => $composableBuilder(
      column: $table.isGstRegistered,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gstin => $composableBuilder(
      column: $table.gstin, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gstRegistrationType => $composableBuilder(
      column: $table.gstRegistrationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankName => $composableBuilder(
      column: $table.bankName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankAccountHolder => $composableBuilder(
      column: $table.bankAccountHolder,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankAccountNumber => $composableBuilder(
      column: $table.bankAccountNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankIfscCode => $composableBuilder(
      column: $table.bankIfscCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankBranchName => $composableBuilder(
      column: $table.bankBranchName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get upiId => $composableBuilder(
      column: $table.upiId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get upiDisplayName => $composableBuilder(
      column: $table.upiDisplayName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get invoiceFooterText => $composableBuilder(
      column: $table.invoiceFooterText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get signaturePath => $composableBuilder(
      column: $table.signaturePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get additionalNotes => $composableBuilder(
      column: $table.additionalNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPendingSync => $composableBuilder(
      column: $table.isPendingSync,
      builder: (column) => ColumnOrderings(column));
}

class $$LocalBusinessProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalBusinessProfilesTable> {
  $$LocalBusinessProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get businessName => $composableBuilder(
      column: $table.businessName, builder: (column) => column);

  GeneratedColumn<String> get legalName =>
      $composableBuilder(column: $table.legalName, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get alternatePhone => $composableBuilder(
      column: $table.alternatePhone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get businessType => $composableBuilder(
      column: $table.businessType, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get addressLine1 => $composableBuilder(
      column: $table.addressLine1, builder: (column) => column);

  GeneratedColumn<String> get addressLine2 => $composableBuilder(
      column: $table.addressLine2, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get pinCode =>
      $composableBuilder(column: $table.pinCode, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<bool> get isGstRegistered => $composableBuilder(
      column: $table.isGstRegistered, builder: (column) => column);

  GeneratedColumn<String> get gstin =>
      $composableBuilder(column: $table.gstin, builder: (column) => column);

  GeneratedColumn<String> get gstRegistrationType => $composableBuilder(
      column: $table.gstRegistrationType, builder: (column) => column);

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get bankAccountHolder => $composableBuilder(
      column: $table.bankAccountHolder, builder: (column) => column);

  GeneratedColumn<String> get bankAccountNumber => $composableBuilder(
      column: $table.bankAccountNumber, builder: (column) => column);

  GeneratedColumn<String> get bankIfscCode => $composableBuilder(
      column: $table.bankIfscCode, builder: (column) => column);

  GeneratedColumn<String> get bankBranchName => $composableBuilder(
      column: $table.bankBranchName, builder: (column) => column);

  GeneratedColumn<String> get upiId =>
      $composableBuilder(column: $table.upiId, builder: (column) => column);

  GeneratedColumn<String> get upiDisplayName => $composableBuilder(
      column: $table.upiDisplayName, builder: (column) => column);

  GeneratedColumn<String> get invoiceFooterText => $composableBuilder(
      column: $table.invoiceFooterText, builder: (column) => column);

  GeneratedColumn<String> get signaturePath => $composableBuilder(
      column: $table.signaturePath, builder: (column) => column);

  GeneratedColumn<String> get additionalNotes => $composableBuilder(
      column: $table.additionalNotes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isPendingSync => $composableBuilder(
      column: $table.isPendingSync, builder: (column) => column);
}

class $$LocalBusinessProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalBusinessProfilesTable,
    LocalBusinessProfile,
    $$LocalBusinessProfilesTableFilterComposer,
    $$LocalBusinessProfilesTableOrderingComposer,
    $$LocalBusinessProfilesTableAnnotationComposer,
    $$LocalBusinessProfilesTableCreateCompanionBuilder,
    $$LocalBusinessProfilesTableUpdateCompanionBuilder,
    (
      LocalBusinessProfile,
      BaseReferences<_$AppDatabase, $LocalBusinessProfilesTable,
          LocalBusinessProfile>
    ),
    LocalBusinessProfile,
    PrefetchHooks Function()> {
  $$LocalBusinessProfilesTableTableManager(
      _$AppDatabase db, $LocalBusinessProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalBusinessProfilesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalBusinessProfilesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalBusinessProfilesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> ownerId = const Value.absent(),
            Value<String> businessName = const Value.absent(),
            Value<String?> legalName = const Value.absent(),
            Value<String> ownerName = const Value.absent(),
            Value<String> phone = const Value.absent(),
            Value<String?> alternatePhone = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String?> businessType = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> logoPath = const Value.absent(),
            Value<String> address = const Value.absent(),
            Value<String?> addressLine1 = const Value.absent(),
            Value<String?> addressLine2 = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String?> state = const Value.absent(),
            Value<String?> pinCode = const Value.absent(),
            Value<String> country = const Value.absent(),
            Value<bool> isGstRegistered = const Value.absent(),
            Value<String?> gstin = const Value.absent(),
            Value<String?> gstRegistrationType = const Value.absent(),
            Value<String?> bankName = const Value.absent(),
            Value<String?> bankAccountHolder = const Value.absent(),
            Value<String?> bankAccountNumber = const Value.absent(),
            Value<String?> bankIfscCode = const Value.absent(),
            Value<String?> bankBranchName = const Value.absent(),
            Value<String?> upiId = const Value.absent(),
            Value<String?> upiDisplayName = const Value.absent(),
            Value<String?> invoiceFooterText = const Value.absent(),
            Value<String?> signaturePath = const Value.absent(),
            Value<String?> additionalNotes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<bool> isPendingSync = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalBusinessProfilesCompanion(
            id: id,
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
            state: state,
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
            createdAt: createdAt,
            updatedAt: updatedAt,
            isPendingSync: isPendingSync,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String ownerId,
            required String businessName,
            Value<String?> legalName = const Value.absent(),
            required String ownerName,
            required String phone,
            Value<String?> alternatePhone = const Value.absent(),
            required String email,
            Value<String?> businessType = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> logoPath = const Value.absent(),
            required String address,
            Value<String?> addressLine1 = const Value.absent(),
            Value<String?> addressLine2 = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String?> state = const Value.absent(),
            Value<String?> pinCode = const Value.absent(),
            Value<String> country = const Value.absent(),
            Value<bool> isGstRegistered = const Value.absent(),
            Value<String?> gstin = const Value.absent(),
            Value<String?> gstRegistrationType = const Value.absent(),
            Value<String?> bankName = const Value.absent(),
            Value<String?> bankAccountHolder = const Value.absent(),
            Value<String?> bankAccountNumber = const Value.absent(),
            Value<String?> bankIfscCode = const Value.absent(),
            Value<String?> bankBranchName = const Value.absent(),
            Value<String?> upiId = const Value.absent(),
            Value<String?> upiDisplayName = const Value.absent(),
            Value<String?> invoiceFooterText = const Value.absent(),
            Value<String?> signaturePath = const Value.absent(),
            Value<String?> additionalNotes = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<bool> isPendingSync = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalBusinessProfilesCompanion.insert(
            id: id,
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
            state: state,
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
            createdAt: createdAt,
            updatedAt: updatedAt,
            isPendingSync: isPendingSync,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LocalBusinessProfilesTable,
                        LocalBusinessProfile>(table),
                    BaseReferences<_$AppDatabase, $LocalBusinessProfilesTable,
                        LocalBusinessProfile>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalBusinessProfilesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $LocalBusinessProfilesTable,
        LocalBusinessProfile,
        $$LocalBusinessProfilesTableFilterComposer,
        $$LocalBusinessProfilesTableOrderingComposer,
        $$LocalBusinessProfilesTableAnnotationComposer,
        $$LocalBusinessProfilesTableCreateCompanionBuilder,
        $$LocalBusinessProfilesTableUpdateCompanionBuilder,
        (
          LocalBusinessProfile,
          BaseReferences<_$AppDatabase, $LocalBusinessProfilesTable,
              LocalBusinessProfile>
        ),
        LocalBusinessProfile,
        PrefetchHooks Function()>;
typedef $$LocalCustomersTableCreateCompanionBuilder = LocalCustomersCompanion
    Function({
  required String id,
  required String businessId,
  required String customerType,
  required String name,
  Value<String?> companyName,
  Value<String?> phone,
  Value<String?> alternatePhone,
  Value<String?> email,
  Value<String?> gstin,
  Value<String?> billingAddress,
  Value<String?> shippingAddress,
  Value<String?> city,
  Value<String?> state,
  Value<String?> pinCode,
  Value<String> country,
  Value<String?> notes,
  Value<bool> isActive,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$LocalCustomersTableUpdateCompanionBuilder = LocalCustomersCompanion
    Function({
  Value<String> id,
  Value<String> businessId,
  Value<String> customerType,
  Value<String> name,
  Value<String?> companyName,
  Value<String?> phone,
  Value<String?> alternatePhone,
  Value<String?> email,
  Value<String?> gstin,
  Value<String?> billingAddress,
  Value<String?> shippingAddress,
  Value<String?> city,
  Value<String?> state,
  Value<String?> pinCode,
  Value<String> country,
  Value<String?> notes,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$LocalCustomersTableFilterComposer
    extends Composer<_$AppDatabase, $LocalCustomersTable> {
  $$LocalCustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessId => $composableBuilder(
      column: $table.businessId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerType => $composableBuilder(
      column: $table.customerType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get companyName => $composableBuilder(
      column: $table.companyName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alternatePhone => $composableBuilder(
      column: $table.alternatePhone,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gstin => $composableBuilder(
      column: $table.gstin, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get billingAddress => $composableBuilder(
      column: $table.billingAddress,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shippingAddress => $composableBuilder(
      column: $table.shippingAddress,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinCode => $composableBuilder(
      column: $table.pinCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$LocalCustomersTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalCustomersTable> {
  $$LocalCustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessId => $composableBuilder(
      column: $table.businessId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerType => $composableBuilder(
      column: $table.customerType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get companyName => $composableBuilder(
      column: $table.companyName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alternatePhone => $composableBuilder(
      column: $table.alternatePhone,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gstin => $composableBuilder(
      column: $table.gstin, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get billingAddress => $composableBuilder(
      column: $table.billingAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shippingAddress => $composableBuilder(
      column: $table.shippingAddress,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinCode => $composableBuilder(
      column: $table.pinCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalCustomersTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalCustomersTable> {
  $$LocalCustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessId => $composableBuilder(
      column: $table.businessId, builder: (column) => column);

  GeneratedColumn<String> get customerType => $composableBuilder(
      column: $table.customerType, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get companyName => $composableBuilder(
      column: $table.companyName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get alternatePhone => $composableBuilder(
      column: $table.alternatePhone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get gstin =>
      $composableBuilder(column: $table.gstin, builder: (column) => column);

  GeneratedColumn<String> get billingAddress => $composableBuilder(
      column: $table.billingAddress, builder: (column) => column);

  GeneratedColumn<String> get shippingAddress => $composableBuilder(
      column: $table.shippingAddress, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get pinCode =>
      $composableBuilder(column: $table.pinCode, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalCustomersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalCustomersTable,
    LocalCustomer,
    $$LocalCustomersTableFilterComposer,
    $$LocalCustomersTableOrderingComposer,
    $$LocalCustomersTableAnnotationComposer,
    $$LocalCustomersTableCreateCompanionBuilder,
    $$LocalCustomersTableUpdateCompanionBuilder,
    (
      LocalCustomer,
      BaseReferences<_$AppDatabase, $LocalCustomersTable, LocalCustomer>
    ),
    LocalCustomer,
    PrefetchHooks Function()> {
  $$LocalCustomersTableTableManager(
      _$AppDatabase db, $LocalCustomersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalCustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalCustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalCustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> businessId = const Value.absent(),
            Value<String> customerType = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> companyName = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> alternatePhone = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> gstin = const Value.absent(),
            Value<String?> billingAddress = const Value.absent(),
            Value<String?> shippingAddress = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String?> state = const Value.absent(),
            Value<String?> pinCode = const Value.absent(),
            Value<String> country = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalCustomersCompanion(
            id: id,
            businessId: businessId,
            customerType: customerType,
            name: name,
            companyName: companyName,
            phone: phone,
            alternatePhone: alternatePhone,
            email: email,
            gstin: gstin,
            billingAddress: billingAddress,
            shippingAddress: shippingAddress,
            city: city,
            state: state,
            pinCode: pinCode,
            country: country,
            notes: notes,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String businessId,
            required String customerType,
            required String name,
            Value<String?> companyName = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<String?> alternatePhone = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> gstin = const Value.absent(),
            Value<String?> billingAddress = const Value.absent(),
            Value<String?> shippingAddress = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String?> state = const Value.absent(),
            Value<String?> pinCode = const Value.absent(),
            Value<String> country = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalCustomersCompanion.insert(
            id: id,
            businessId: businessId,
            customerType: customerType,
            name: name,
            companyName: companyName,
            phone: phone,
            alternatePhone: alternatePhone,
            email: email,
            gstin: gstin,
            billingAddress: billingAddress,
            shippingAddress: shippingAddress,
            city: city,
            state: state,
            pinCode: pinCode,
            country: country,
            notes: notes,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LocalCustomersTable, LocalCustomer>(table),
                    BaseReferences<_$AppDatabase, $LocalCustomersTable,
                        LocalCustomer>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalCustomersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalCustomersTable,
    LocalCustomer,
    $$LocalCustomersTableFilterComposer,
    $$LocalCustomersTableOrderingComposer,
    $$LocalCustomersTableAnnotationComposer,
    $$LocalCustomersTableCreateCompanionBuilder,
    $$LocalCustomersTableUpdateCompanionBuilder,
    (
      LocalCustomer,
      BaseReferences<_$AppDatabase, $LocalCustomersTable, LocalCustomer>
    ),
    LocalCustomer,
    PrefetchHooks Function()>;
typedef $$LocalCatalogItemsTableCreateCompanionBuilder
    = LocalCatalogItemsCompanion Function({
  required String id,
  required String businessId,
  required String itemType,
  required String name,
  Value<String?> description,
  Value<String?> sku,
  Value<String?> category,
  Value<String> unit,
  required int sellingPricePaise,
  Value<String?> hsnCode,
  Value<String?> sacCode,
  Value<bool> isActive,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$LocalCatalogItemsTableUpdateCompanionBuilder
    = LocalCatalogItemsCompanion Function({
  Value<String> id,
  Value<String> businessId,
  Value<String> itemType,
  Value<String> name,
  Value<String?> description,
  Value<String?> sku,
  Value<String?> category,
  Value<String> unit,
  Value<int> sellingPricePaise,
  Value<String?> hsnCode,
  Value<String?> sacCode,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$LocalCatalogItemsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalCatalogItemsTable> {
  $$LocalCatalogItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessId => $composableBuilder(
      column: $table.businessId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get itemType => $composableBuilder(
      column: $table.itemType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sku => $composableBuilder(
      column: $table.sku, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sellingPricePaise => $composableBuilder(
      column: $table.sellingPricePaise,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hsnCode => $composableBuilder(
      column: $table.hsnCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sacCode => $composableBuilder(
      column: $table.sacCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$LocalCatalogItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalCatalogItemsTable> {
  $$LocalCatalogItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessId => $composableBuilder(
      column: $table.businessId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get itemType => $composableBuilder(
      column: $table.itemType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sku => $composableBuilder(
      column: $table.sku, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sellingPricePaise => $composableBuilder(
      column: $table.sellingPricePaise,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hsnCode => $composableBuilder(
      column: $table.hsnCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sacCode => $composableBuilder(
      column: $table.sacCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalCatalogItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalCatalogItemsTable> {
  $$LocalCatalogItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessId => $composableBuilder(
      column: $table.businessId, builder: (column) => column);

  GeneratedColumn<String> get itemType =>
      $composableBuilder(column: $table.itemType, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get sku =>
      $composableBuilder(column: $table.sku, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get sellingPricePaise => $composableBuilder(
      column: $table.sellingPricePaise, builder: (column) => column);

  GeneratedColumn<String> get hsnCode =>
      $composableBuilder(column: $table.hsnCode, builder: (column) => column);

  GeneratedColumn<String> get sacCode =>
      $composableBuilder(column: $table.sacCode, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalCatalogItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalCatalogItemsTable,
    LocalCatalogItem,
    $$LocalCatalogItemsTableFilterComposer,
    $$LocalCatalogItemsTableOrderingComposer,
    $$LocalCatalogItemsTableAnnotationComposer,
    $$LocalCatalogItemsTableCreateCompanionBuilder,
    $$LocalCatalogItemsTableUpdateCompanionBuilder,
    (
      LocalCatalogItem,
      BaseReferences<_$AppDatabase, $LocalCatalogItemsTable, LocalCatalogItem>
    ),
    LocalCatalogItem,
    PrefetchHooks Function()> {
  $$LocalCatalogItemsTableTableManager(
      _$AppDatabase db, $LocalCatalogItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalCatalogItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalCatalogItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalCatalogItemsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> businessId = const Value.absent(),
            Value<String> itemType = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> sku = const Value.absent(),
            Value<String?> category = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<int> sellingPricePaise = const Value.absent(),
            Value<String?> hsnCode = const Value.absent(),
            Value<String?> sacCode = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalCatalogItemsCompanion(
            id: id,
            businessId: businessId,
            itemType: itemType,
            name: name,
            description: description,
            sku: sku,
            category: category,
            unit: unit,
            sellingPricePaise: sellingPricePaise,
            hsnCode: hsnCode,
            sacCode: sacCode,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String businessId,
            required String itemType,
            required String name,
            Value<String?> description = const Value.absent(),
            Value<String?> sku = const Value.absent(),
            Value<String?> category = const Value.absent(),
            Value<String> unit = const Value.absent(),
            required int sellingPricePaise,
            Value<String?> hsnCode = const Value.absent(),
            Value<String?> sacCode = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalCatalogItemsCompanion.insert(
            id: id,
            businessId: businessId,
            itemType: itemType,
            name: name,
            description: description,
            sku: sku,
            category: category,
            unit: unit,
            sellingPricePaise: sellingPricePaise,
            hsnCode: hsnCode,
            sacCode: sacCode,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LocalCatalogItemsTable, LocalCatalogItem>(
                        table),
                    BaseReferences<_$AppDatabase, $LocalCatalogItemsTable,
                        LocalCatalogItem>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalCatalogItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalCatalogItemsTable,
    LocalCatalogItem,
    $$LocalCatalogItemsTableFilterComposer,
    $$LocalCatalogItemsTableOrderingComposer,
    $$LocalCatalogItemsTableAnnotationComposer,
    $$LocalCatalogItemsTableCreateCompanionBuilder,
    $$LocalCatalogItemsTableUpdateCompanionBuilder,
    (
      LocalCatalogItem,
      BaseReferences<_$AppDatabase, $LocalCatalogItemsTable, LocalCatalogItem>
    ),
    LocalCatalogItem,
    PrefetchHooks Function()>;
typedef $$LocalDeviceInfosTableCreateCompanionBuilder
    = LocalDeviceInfosCompanion Function({
  required String id,
  required String deviceUuid,
  required String deviceName,
  required String platform,
  required String appVersion,
  required DateTime createdAt,
  required DateTime lastSeenAt,
  Value<int> rowid,
});
typedef $$LocalDeviceInfosTableUpdateCompanionBuilder
    = LocalDeviceInfosCompanion Function({
  Value<String> id,
  Value<String> deviceUuid,
  Value<String> deviceName,
  Value<String> platform,
  Value<String> appVersion,
  Value<DateTime> createdAt,
  Value<DateTime> lastSeenAt,
  Value<int> rowid,
});

class $$LocalDeviceInfosTableFilterComposer
    extends Composer<_$AppDatabase, $LocalDeviceInfosTable> {
  $$LocalDeviceInfosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceName => $composableBuilder(
      column: $table.deviceName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get appVersion => $composableBuilder(
      column: $table.appVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => ColumnFilters(column));
}

class $$LocalDeviceInfosTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalDeviceInfosTable> {
  $$LocalDeviceInfosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceName => $composableBuilder(
      column: $table.deviceName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get appVersion => $composableBuilder(
      column: $table.appVersion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalDeviceInfosTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalDeviceInfosTable> {
  $$LocalDeviceInfosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceUuid => $composableBuilder(
      column: $table.deviceUuid, builder: (column) => column);

  GeneratedColumn<String> get deviceName => $composableBuilder(
      column: $table.deviceName, builder: (column) => column);

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get appVersion => $composableBuilder(
      column: $table.appVersion, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => column);
}

class $$LocalDeviceInfosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalDeviceInfosTable,
    LocalDeviceInfo,
    $$LocalDeviceInfosTableFilterComposer,
    $$LocalDeviceInfosTableOrderingComposer,
    $$LocalDeviceInfosTableAnnotationComposer,
    $$LocalDeviceInfosTableCreateCompanionBuilder,
    $$LocalDeviceInfosTableUpdateCompanionBuilder,
    (
      LocalDeviceInfo,
      BaseReferences<_$AppDatabase, $LocalDeviceInfosTable, LocalDeviceInfo>
    ),
    LocalDeviceInfo,
    PrefetchHooks Function()> {
  $$LocalDeviceInfosTableTableManager(
      _$AppDatabase db, $LocalDeviceInfosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDeviceInfosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalDeviceInfosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalDeviceInfosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> deviceUuid = const Value.absent(),
            Value<String> deviceName = const Value.absent(),
            Value<String> platform = const Value.absent(),
            Value<String> appVersion = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> lastSeenAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalDeviceInfosCompanion(
            id: id,
            deviceUuid: deviceUuid,
            deviceName: deviceName,
            platform: platform,
            appVersion: appVersion,
            createdAt: createdAt,
            lastSeenAt: lastSeenAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String deviceUuid,
            required String deviceName,
            required String platform,
            required String appVersion,
            required DateTime createdAt,
            required DateTime lastSeenAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalDeviceInfosCompanion.insert(
            id: id,
            deviceUuid: deviceUuid,
            deviceName: deviceName,
            platform: platform,
            appVersion: appVersion,
            createdAt: createdAt,
            lastSeenAt: lastSeenAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LocalDeviceInfosTable, LocalDeviceInfo>(table),
                    BaseReferences<_$AppDatabase, $LocalDeviceInfosTable,
                        LocalDeviceInfo>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalDeviceInfosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalDeviceInfosTable,
    LocalDeviceInfo,
    $$LocalDeviceInfosTableFilterComposer,
    $$LocalDeviceInfosTableOrderingComposer,
    $$LocalDeviceInfosTableAnnotationComposer,
    $$LocalDeviceInfosTableCreateCompanionBuilder,
    $$LocalDeviceInfosTableUpdateCompanionBuilder,
    (
      LocalDeviceInfo,
      BaseReferences<_$AppDatabase, $LocalDeviceInfosTable, LocalDeviceInfo>
    ),
    LocalDeviceInfo,
    PrefetchHooks Function()>;
typedef $$LocalAuthSessionsTableCreateCompanionBuilder
    = LocalAuthSessionsCompanion Function({
  required String userId,
  required String email,
  required String fullName,
  Value<String?> phone,
  Value<bool> hasBusinessProfile,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$LocalAuthSessionsTableUpdateCompanionBuilder
    = LocalAuthSessionsCompanion Function({
  Value<String> userId,
  Value<String> email,
  Value<String> fullName,
  Value<String?> phone,
  Value<bool> hasBusinessProfile,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$LocalAuthSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalAuthSessionsTable> {
  $$LocalAuthSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get hasBusinessProfile => $composableBuilder(
      column: $table.hasBusinessProfile,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$LocalAuthSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalAuthSessionsTable> {
  $$LocalAuthSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get hasBusinessProfile => $composableBuilder(
      column: $table.hasBusinessProfile,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalAuthSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalAuthSessionsTable> {
  $$LocalAuthSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<bool> get hasBusinessProfile => $composableBuilder(
      column: $table.hasBusinessProfile, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalAuthSessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalAuthSessionsTable,
    LocalAuthSession,
    $$LocalAuthSessionsTableFilterComposer,
    $$LocalAuthSessionsTableOrderingComposer,
    $$LocalAuthSessionsTableAnnotationComposer,
    $$LocalAuthSessionsTableCreateCompanionBuilder,
    $$LocalAuthSessionsTableUpdateCompanionBuilder,
    (
      LocalAuthSession,
      BaseReferences<_$AppDatabase, $LocalAuthSessionsTable, LocalAuthSession>
    ),
    LocalAuthSession,
    PrefetchHooks Function()> {
  $$LocalAuthSessionsTableTableManager(
      _$AppDatabase db, $LocalAuthSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalAuthSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalAuthSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalAuthSessionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> userId = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String?> phone = const Value.absent(),
            Value<bool> hasBusinessProfile = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalAuthSessionsCompanion(
            userId: userId,
            email: email,
            fullName: fullName,
            phone: phone,
            hasBusinessProfile: hasBusinessProfile,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String userId,
            required String email,
            required String fullName,
            Value<String?> phone = const Value.absent(),
            Value<bool> hasBusinessProfile = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalAuthSessionsCompanion.insert(
            userId: userId,
            email: email,
            fullName: fullName,
            phone: phone,
            hasBusinessProfile: hasBusinessProfile,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LocalAuthSessionsTable, LocalAuthSession>(
                        table),
                    BaseReferences<_$AppDatabase, $LocalAuthSessionsTable,
                        LocalAuthSession>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalAuthSessionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalAuthSessionsTable,
    LocalAuthSession,
    $$LocalAuthSessionsTableFilterComposer,
    $$LocalAuthSessionsTableOrderingComposer,
    $$LocalAuthSessionsTableAnnotationComposer,
    $$LocalAuthSessionsTableCreateCompanionBuilder,
    $$LocalAuthSessionsTableUpdateCompanionBuilder,
    (
      LocalAuthSession,
      BaseReferences<_$AppDatabase, $LocalAuthSessionsTable, LocalAuthSession>
    ),
    LocalAuthSession,
    PrefetchHooks Function()>;
typedef $$AppPreferencesTableCreateCompanionBuilder = AppPreferencesCompanion
    Function({
  required String key,
  required String value,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$AppPreferencesTableUpdateCompanionBuilder = AppPreferencesCompanion
    Function({
  Value<String> key,
  Value<String> value,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$AppPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$AppPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$AppPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppPreferencesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppPreferencesTable,
    AppPreference,
    $$AppPreferencesTableFilterComposer,
    $$AppPreferencesTableOrderingComposer,
    $$AppPreferencesTableAnnotationComposer,
    $$AppPreferencesTableCreateCompanionBuilder,
    $$AppPreferencesTableUpdateCompanionBuilder,
    (
      AppPreference,
      BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreference>
    ),
    AppPreference,
    PrefetchHooks Function()> {
  $$AppPreferencesTableTableManager(
      _$AppDatabase db, $AppPreferencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppPreferencesCompanion(
            key: key,
            value: value,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AppPreferencesCompanion.insert(
            key: key,
            value: value,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AppPreferencesTable, AppPreference>(table),
                    BaseReferences<_$AppDatabase, $AppPreferencesTable,
                        AppPreference>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppPreferencesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppPreferencesTable,
    AppPreference,
    $$AppPreferencesTableFilterComposer,
    $$AppPreferencesTableOrderingComposer,
    $$AppPreferencesTableAnnotationComposer,
    $$AppPreferencesTableCreateCompanionBuilder,
    $$AppPreferencesTableUpdateCompanionBuilder,
    (
      AppPreference,
      BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreference>
    ),
    AppPreference,
    PrefetchHooks Function()>;
typedef $$SchemaRecordsTableCreateCompanionBuilder = SchemaRecordsCompanion
    Function({
  Value<int> version,
  required String description,
  required DateTime appliedAt,
});
typedef $$SchemaRecordsTableUpdateCompanionBuilder = SchemaRecordsCompanion
    Function({
  Value<int> version,
  Value<String> description,
  Value<DateTime> appliedAt,
});

class $$SchemaRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SchemaRecordsTable> {
  $$SchemaRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get appliedAt => $composableBuilder(
      column: $table.appliedAt, builder: (column) => ColumnFilters(column));
}

class $$SchemaRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SchemaRecordsTable> {
  $$SchemaRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get appliedAt => $composableBuilder(
      column: $table.appliedAt, builder: (column) => ColumnOrderings(column));
}

class $$SchemaRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SchemaRecordsTable> {
  $$SchemaRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get appliedAt =>
      $composableBuilder(column: $table.appliedAt, builder: (column) => column);
}

class $$SchemaRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SchemaRecordsTable,
    SchemaRecord,
    $$SchemaRecordsTableFilterComposer,
    $$SchemaRecordsTableOrderingComposer,
    $$SchemaRecordsTableAnnotationComposer,
    $$SchemaRecordsTableCreateCompanionBuilder,
    $$SchemaRecordsTableUpdateCompanionBuilder,
    (
      SchemaRecord,
      BaseReferences<_$AppDatabase, $SchemaRecordsTable, SchemaRecord>
    ),
    SchemaRecord,
    PrefetchHooks Function()> {
  $$SchemaRecordsTableTableManager(_$AppDatabase db, $SchemaRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchemaRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchemaRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchemaRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> version = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<DateTime> appliedAt = const Value.absent(),
          }) =>
              SchemaRecordsCompanion(
            version: version,
            description: description,
            appliedAt: appliedAt,
          ),
          createCompanionCallback: ({
            Value<int> version = const Value.absent(),
            required String description,
            required DateTime appliedAt,
          }) =>
              SchemaRecordsCompanion.insert(
            version: version,
            description: description,
            appliedAt: appliedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SchemaRecordsTable, SchemaRecord>(table),
                    BaseReferences<_$AppDatabase, $SchemaRecordsTable,
                        SchemaRecord>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SchemaRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SchemaRecordsTable,
    SchemaRecord,
    $$SchemaRecordsTableFilterComposer,
    $$SchemaRecordsTableOrderingComposer,
    $$SchemaRecordsTableAnnotationComposer,
    $$SchemaRecordsTableCreateCompanionBuilder,
    $$SchemaRecordsTableUpdateCompanionBuilder,
    (
      SchemaRecord,
      BaseReferences<_$AppDatabase, $SchemaRecordsTable, SchemaRecord>
    ),
    SchemaRecord,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalBusinessProfilesTableTableManager get localBusinessProfiles =>
      $$LocalBusinessProfilesTableTableManager(_db, _db.localBusinessProfiles);
  $$LocalCustomersTableTableManager get localCustomers =>
      $$LocalCustomersTableTableManager(_db, _db.localCustomers);
  $$LocalCatalogItemsTableTableManager get localCatalogItems =>
      $$LocalCatalogItemsTableTableManager(_db, _db.localCatalogItems);
  $$LocalDeviceInfosTableTableManager get localDeviceInfos =>
      $$LocalDeviceInfosTableTableManager(_db, _db.localDeviceInfos);
  $$LocalAuthSessionsTableTableManager get localAuthSessions =>
      $$LocalAuthSessionsTableTableManager(_db, _db.localAuthSessions);
  $$AppPreferencesTableTableManager get appPreferences =>
      $$AppPreferencesTableTableManager(_db, _db.appPreferences);
  $$SchemaRecordsTableTableManager get schemaRecords =>
      $$SchemaRecordsTableTableManager(_db, _db.schemaRecords);
}
