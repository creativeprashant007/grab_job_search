abstract final class Validators {
  static String? email(String? value) {
    final text = value?.trim() ?? '';
    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(text) ? null : 'Enter a valid email address.';
  }
  static String? password(String? value) => (value ?? '').length >= 8 ? null : 'Use at least 8 characters.';
  static String? requiredText(String? value) => (value ?? '').trim().isEmpty ? 'This field is required.' : null;
  static String? phone(String? value) => RegExp(r'^\+?[0-9 ()-]{7,20}$').hasMatch(value?.trim() ?? '') ? null : 'Enter a valid phone number, including country code.';
}
