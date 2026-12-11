import 'package:flutter_test/flutter_test.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/features/authentication/domain/auth_models.dart';
import 'package:smartbill_app/features/business_profile/domain/business_profile.dart';

void main() {
  test('GSTIN validation accepts blank or valid 15-char GSTIN and rejects bad input',
      () {
    expect(BusinessProfile.validateGstin(null), isNull);
    expect(BusinessProfile.validateGstin('   '), isNull);
    expect(BusinessProfile.validateGstin('24aabcp1234a1z5'), isNull);
    expect(BusinessProfile.validateGstin('INVALID'), isNotNull);
  });

  test('OwnerUser and BusinessProfile parse backend JSON cleanly', () {
    final user = OwnerUser.fromJson({
      'id': '11111111-1111-1111-1111-111111111111',
      'email': 'owner@example.com',
      'full_name': 'Ramesh Patel',
      'phone': '+919876543210',
      'has_business_profile': true,
    });
    expect(user.fullName, 'Ramesh Patel');
    expect(user.hasBusinessProfile, isTrue);

    final business = BusinessProfile.fromJson({
      'id': '22222222-2222-2222-2222-222222222222',
      'owner_id': user.id,
      'business_name': 'Patel Electronics',
      'owner_name': 'Ramesh Patel',
      'phone': '+919876543210',
      'email': 'billing@example.com',
      'address': '12 MG Road',
      'gstin': '24AABCP1234A1Z5',
      'business_type': 'Retail',
      'created_at': '2026-12-11T05:00:00Z',
      'updated_at': '2026-12-11T05:00:00Z',
    });
    expect(business.businessName, 'Patel Electronics');
    expect(business.isPendingSync, isFalse);
  });

  test('AppEnvironment parses development and production', () {
    expect(AppEnvironment.fromString('production'), AppEnvironment.production);
    expect(AppEnvironment.fromString('prod'), AppEnvironment.production);
    expect(AppEnvironment.fromString('development'), AppEnvironment.development);
  });
}
