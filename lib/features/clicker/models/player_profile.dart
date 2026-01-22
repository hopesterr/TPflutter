class PlayerProfile {
  final String username;
  final DateTime createdAt;

  PlayerProfile({
    required this.username,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PlayerProfile.fromJson(Map<String, dynamic> json) => PlayerProfile(
        username: json['username'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  PlayerProfile copyWith({
    String? username,
    DateTime? createdAt,
  }) {
    return PlayerProfile(
      username: username ?? this.username,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static PlayerProfile defaultProfile() {
    return PlayerProfile(
      username: 'Joueur',
      createdAt: DateTime.now(),
    );
  }
}
