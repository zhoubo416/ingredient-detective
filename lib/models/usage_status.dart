class UsageStatus {
  final int limit;
  final int used;
  final int remaining;
  final DateTime? resetAt;

  UsageStatus({
    required this.limit,
    required this.used,
    required this.remaining,
    this.resetAt,
  });

  factory UsageStatus.fromMap(Map<String, dynamic> map) {
    return UsageStatus(
      limit: (map['limit'] as num?)?.toInt() ?? 0,
      used: (map['used'] as num?)?.toInt() ?? 0,
      remaining: (map['remaining'] as num?)?.toInt() ?? 0,
      resetAt: DateTime.tryParse(map['resetAt']?.toString() ?? ''),
    );
  }
}
