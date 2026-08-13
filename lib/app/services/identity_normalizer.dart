class IdentityNormalizer {
  IdentityNormalizer._();

  static const maxLength = 48;

  static String normalize(String raw) {
    return raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  static bool isValid(String raw) {
    final value = normalize(raw);
    return value.isNotEmpty && value.length <= maxLength;
  }

  /// Keeps the original identity internally. This is only for display.
  static String displayPhrase(String raw) {
    var value = normalize(raw).replaceAll(RegExp(r'[.!?]+$'), '');
    final lower = value.toLowerCase();
    if (lower.startsWith('i am ')) {
      value = value.substring(5);
    } else if (lower.startsWith("i'm ")) {
      value = value.substring(4);
    }
    value = value.trim();
    if (value.isEmpty) return 'I AM';
    return 'I AM ${value.toUpperCase()}';
  }
}
