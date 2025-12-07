class PasswordComplexity {
  final bool requireDigit;
  final bool requireLowercase;
  final bool requireNonAlphanumeric;
  final bool requireUppercase;
  final int requiredLength;

  PasswordComplexity({
    required this.requireDigit,
    required this.requireLowercase,
    required this.requireNonAlphanumeric,
    required this.requireUppercase,
    required this.requiredLength,
  });

  factory PasswordComplexity.fromJson(Map<String, dynamic> json) {
    return PasswordComplexity(
      requireDigit: json['setting']['requireDigit'] ?? false,
      requireLowercase: json['setting']['requireLowercase'] ?? false,
      requireNonAlphanumeric: json['setting']['requireNonAlphanumeric'] ?? false,
      requireUppercase: json['setting']['requireUppercase'] ?? false,
      requiredLength: json['setting']['requiredLength'] ?? 7,
    );
  }
}