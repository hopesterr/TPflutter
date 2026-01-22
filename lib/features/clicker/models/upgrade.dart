class Upgrade {
  final String id;
  final String title;
  final String description;
  final int unlockScore;
  final int cost;
  final int clicksPerTick;
  final int tickSeconds;
  int ownedCount;

  Upgrade({
    required this.id,
    required this.title,
    required this.description,
    required this.unlockScore,
    required this.cost,
    required this.clicksPerTick,
    required this.tickSeconds,
    this.ownedCount = 0,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'unlockScore': unlockScore,
        'cost': cost,
        'clicksPerTick': clicksPerTick,
        'tickSeconds': tickSeconds,
        'ownedCount': ownedCount,
      };

  factory Upgrade.fromJson(Map<String, dynamic> json) => Upgrade(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        unlockScore: json['unlockScore'] as int,
        cost: json['cost'] as int,
        clicksPerTick: json['clicksPerTick'] as int,
        tickSeconds: json['tickSeconds'] as int,
        ownedCount: json['ownedCount'] as int? ?? 0,
      );

  Upgrade copyWith({
    String? id,
    String? title,
    String? description,
    int? unlockScore,
    int? cost,
    int? clicksPerTick,
    int? tickSeconds,
    int? ownedCount,
  }) {
    return Upgrade(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      unlockScore: unlockScore ?? this.unlockScore,
      cost: cost ?? this.cost,
      clicksPerTick: clicksPerTick ?? this.clicksPerTick,
      tickSeconds: tickSeconds ?? this.tickSeconds,
      ownedCount: ownedCount ?? this.ownedCount,
    );
  }

  static List<Upgrade> getDefaultUpgrades() {
    return [
      Upgrade(
        id: 'auto_clicker_1',
        title: 'Auto Clicker I',
        description: 'Génère +1 clic toutes les 10 secondes',
        unlockScore: 10,
        cost: 10,
        clicksPerTick: 1,
        tickSeconds: 10,
      ),
      Upgrade(
        id: 'auto_clicker_2',
        title: 'Auto Clicker II',
        description: 'Génère +2 clics toutes les 8 secondes',
        unlockScore: 50,
        cost: 50,
        clicksPerTick: 2,
        tickSeconds: 8,
      ),
      Upgrade(
        id: 'auto_clicker_3',
        title: 'Auto Clicker III',
        description: 'Génère +5 clics toutes les 5 secondes',
        unlockScore: 150,
        cost: 150,
        clicksPerTick: 5,
        tickSeconds: 5,
      ),
    ];
  }
}
