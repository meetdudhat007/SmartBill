/// Shared validation helpers matching backend Pydantic constraints.
abstract final class SmartBillValidators {
  static final RegExp gstinPattern = RegExp(
    r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$',
  );
  static final RegExp indiaPinPattern = RegExp(r'^[1-9][0-9]{5}$');
  static final RegExp ifscPattern = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');
  static final RegExp upiIdPattern =
      RegExp(r'^[a-zA-Z0-9._-]{2,64}@[a-zA-Z0-9.-]{2,64}$');
  static final RegExp phonePattern = RegExp(r'^\+?[0-9][0-9\s\-()]{5,24}$');
  static final RegExp hsnPattern = RegExp(r'^[0-9]{4,8}$');
  static final RegExp sacPattern = RegExp(r'^[0-9]{4,6}$');

  static String? validateRequiredText(
    String? value, {
    required String label,
    int minLength = 1,
    int maxLength = 200,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return '$label is required';
    if (trimmed.length < minLength) {
      return '$label must be at least $minLength characters';
    }
    if (trimmed.length > maxLength) {
      return '$label must be at most $maxLength characters';
    }
    return null;
  }

  static String? validateOptionalEmail(String? value, {bool required = false}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return required ? 'Email is required' : null;
    }
    if (!trimmed.contains('@') || !trimmed.contains('.')) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validateOptionalPhone(String? value, {bool required = false}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return required ? 'Phone number is required' : null;
    }
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (!phonePattern.hasMatch(trimmed) ||
        digits.length < 7 ||
        digits.length > 15) {
      return 'Enter a valid phone number (7-15 digits)';
    }
    return null;
  }

  static String? validateOptionalGstin(String? value, {bool required = false}) {
    final normalized = value?.trim().toUpperCase() ?? '';
    if (normalized.isEmpty) {
      return required ? 'GSTIN is required when GST is enabled' : null;
    }
    if (!gstinPattern.hasMatch(normalized)) {
      return 'GSTIN must be 15 valid characters (e.g. 24AABCP1234A1Z5)';
    }
    return null;
  }

  static String? validateOptionalPinCode(
    String? value, {
    String country = 'India',
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final countryNorm = country.trim().toLowerCase();
    if ((countryNorm == 'india' || countryNorm == 'in') &&
        !indiaPinPattern.hasMatch(trimmed)) {
      return 'Enter a valid 6-digit Indian PIN code';
    }
    if (trimmed.length > 12) return 'PIN code is too long';
    return null;
  }

  static String? validateOptionalIfsc(String? value) {
    final normalized = value?.trim().toUpperCase() ?? '';
    if (normalized.isEmpty) return null;
    if (!ifscPattern.hasMatch(normalized)) {
      return 'IFSC must be 11 characters (e.g. SBIN0001234)';
    }
    return null;
  }

  static String? validateOptionalUpiId(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    if (!upiIdPattern.hasMatch(trimmed)) {
      return 'Enter a valid UPI ID (e.g. business@bank)';
    }
    return null;
  }

  static String? validateOptionalBankAccount(String? value) {
    final cleaned = (value?.trim() ?? '').replaceAll(' ', '');
    if (cleaned.isEmpty) return null;
    if (!RegExp(r'^[a-zA-Z0-9]{6,50}$').hasMatch(cleaned)) {
      return 'Account number must be 6-50 alphanumeric characters';
    }
    return null;
  }

  static String? validateOptionalHsn(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    if (!hsnPattern.hasMatch(trimmed)) {
      return 'HSN code must be 4 to 8 digits';
    }
    return null;
  }

  static String? validateOptionalSac(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    if (!sacPattern.hasMatch(trimmed)) {
      return 'SAC code must be 4 to 6 digits';
    }
    return null;
  }

  static String? validateOptionalImagePath(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final lower = trimmed.toLowerCase();
    const allowed = ['.png', '.jpg', '.jpeg', '.webp'];
    if (!allowed.any(lower.endsWith)) {
      return 'Supported image formats: PNG, JPG, JPEG, WEBP';
    }
    return null;
  }
}
