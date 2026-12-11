import 'package:equatable/equatable.dart';

enum CustomerType {
  individual('individual', 'Individual'),
  business('business', 'Business');

  const CustomerType(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static CustomerType fromApi(String value) {
    return value == 'business'
        ? CustomerType.business
        : CustomerType.individual;
  }
}

class Customer extends Equatable {
  const Customer({
    required this.id,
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
    this.country = 'India',
    this.notes,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String businessId;
  final CustomerType customerType;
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

  bool get isGstRegistered => gstin != null && gstin!.trim().isNotEmpty;

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      customerType: CustomerType.fromApi(json['customer_type'] as String),
      name: json['name'] as String,
      companyName: json['company_name'] as String?,
      phone: json['phone'] as String?,
      alternatePhone: json['alternate_phone'] as String?,
      email: json['email'] as String?,
      gstin: json['gstin'] as String?,
      billingAddress: json['billing_address'] as String?,
      shippingAddress: json['shipping_address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      pinCode: json['pin_code'] as String?,
      country: (json['country'] as String?) ?? 'India',
      notes: json['notes'] as String?,
      isActive: (json['is_active'] as bool?) ?? true,
      createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
      updatedAt: DateTime.parse(json['updated_at'] as String).toUtc(),
    );
  }

  @override
  List<Object?> get props => [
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
        updatedAt,
      ];
}

class CustomerInput {
  const CustomerInput({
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
    this.country = 'India',
    this.notes,
  });

  final CustomerType customerType;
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

  static String? _clean(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_type': customerType.apiValue,
      'name': name.trim(),
      'company_name': _clean(companyName),
      'phone': _clean(phone),
      'alternate_phone': _clean(alternatePhone),
      'email': _clean(email)?.toLowerCase(),
      'gstin': _clean(gstin)?.toUpperCase(),
      'billing_address': _clean(billingAddress),
      'shipping_address': _clean(shippingAddress),
      'city': _clean(city),
      'state': _clean(state),
      'pin_code': _clean(pinCode),
      'country': country.trim().isEmpty ? 'India' : country.trim(),
      'notes': _clean(notes),
    };
  }
}

class CustomerPageResult {
  const CustomerPageResult({
    required this.items,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.totalPages,
    this.fromCache = false,
  });

  final List<Customer> items;
  final int total;
  final int page;
  final int pageSize;
  final int totalPages;
  final bool fromCache;
}
