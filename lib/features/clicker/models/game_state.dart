import 'upgrade.dart';

class GameState {
  final int score;
  final int totalManualClicks;
  final List<Upgrade> upgrades;
  final bool autoClickEnabled;

  GameState({
    required this.score,
    required this.totalManualClicks,
    required this.upgrades,
    required this.autoClickEnabled,
  });

  Map<String, dynamic> toJson() => {
        'score': score,
        'totalManualClicks': totalManualClicks,
        'upgrades': upgrades.map((u) => u.toJson()).toList(),
        'autoClickEnabled': autoClickEnabled,
      };

  factory GameState.fromJson(Map<String, dynamic> json) => GameState(
        score: json['score'] as int? ?? 0,
        totalManualClicks: json['totalManualClicks'] as int? ?? 0,
        upgrades: (json['upgrades'] as List<dynamic>?)
                ?.map((u) => Upgrade.fromJson(u as Map<String, dynamic>))
                .toList() ??
            Upgrade.getDefaultUpgrades(),
        autoClickEnabled: json['autoClickEnabled'] as bool? ?? false,
      );

  GameState copyWith({
    int? score,
    int? totalManualClicks,
    List<Upgrade>? upgrades,
    bool? autoClickEnabled,
  }) {
    return GameState(
      score: score ?? this.score,
      totalManualClicks: totalManualClicks ?? this.totalManualClicks,
      upgrades: upgrades ?? this.upgrades,
      autoClickEnabled: autoClickEnabled ?? this.autoClickEnabled,
    );
  }

  int getTotalAutoClicksPerSecond() {
    int total = 0;
    for (final upgrade in upgrades) {
      if (upgrade.ownedCount > 0) {
        total += (upgrade.clicksPerTick * upgrade.ownedCount) ~/
            upgrade.tickSeconds;
      }
    }
    return total;
  }

  static GameState initial() {
    return GameState(
      score: 0,
      totalManualClicks: 0,
      upgrades: Upgrade.getDefaultUpgrades(),
      autoClickEnabled: false,
    );
  }
}
