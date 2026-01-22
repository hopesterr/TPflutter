import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game_state.dart';
import '../models/upgrade.dart';
import '../data/local_storage.dart';

class GameNotifier extends StateNotifier<GameState> {
  final LocalStorage _storage = LocalStorage();
  final Map<String, Timer> _upgradeTimers = {};

  GameNotifier() : super(GameState.initial()) {
    _loadGameState();
  }

  Future<void> _loadGameState() async {
    try {
      final gameState = await _storage.loadGameState();
      if (gameState != null) {
        state = gameState;
        if (gameState.autoClickEnabled) {
          _startAutoClickers();
        }
      }
    } catch (e) {
      print('Erreur lors du chargement du game state: $e');
    }
  }

  Future<void> _saveGameState() async {
    try {
      await _storage.saveGameState(state);
    } catch (e) {
      print('Erreur lors de la sauvegarde du game state: $e');
    }
  }

  void incrementScore() {
    state = state.copyWith(
      score: state.score + 1,
      totalManualClicks: state.totalManualClicks + 1,
    );
    _saveGameState();
  }

  void buyUpgrade(String upgradeId) {
    final upgradeIndex = state.upgrades.indexWhere((u) => u.id == upgradeId);
    if (upgradeIndex == -1) return;

    final upgrade = state.upgrades[upgradeIndex];
    if (state.score < upgrade.cost) return;

    final updatedUpgrades = List<Upgrade>.from(state.upgrades);
    updatedUpgrades[upgradeIndex] = upgrade.copyWith(
      ownedCount: upgrade.ownedCount + 1,
    );

    state = state.copyWith(
      score: state.score - upgrade.cost,
      upgrades: updatedUpgrades,
      autoClickEnabled: true,
    );

    _saveGameState();
    _startAutoClickers();
  }

  void _startAutoClickers() {
    _stopAllTimers();

    for (final upgrade in state.upgrades) {
      if (upgrade.ownedCount > 0) {
        _startUpgradeTimer(upgrade);
      }
    }
  }

  void _startUpgradeTimer(Upgrade upgrade) {
    _upgradeTimers[upgrade.id]?.cancel();

    _upgradeTimers[upgrade.id] = Timer.periodic(
      Duration(seconds: upgrade.tickSeconds),
      (timer) {
        final currentUpgrade = state.upgrades.firstWhere(
          (u) => u.id == upgrade.id,
          orElse: () => upgrade,
        );
        if (currentUpgrade.ownedCount > 0) {
          final clicksToAdd = currentUpgrade.clicksPerTick * currentUpgrade.ownedCount;
          state = state.copyWith(score: state.score + clicksToAdd);
          _saveGameState();
        } else {
          timer.cancel();
          _upgradeTimers.remove(upgrade.id);
        }
      },
    );
  }

  void _stopAllTimers() {
    for (final timer in _upgradeTimers.values) {
      timer.cancel();
    }
    _upgradeTimers.clear();
  }

  void stopAutoClicker() {
    _stopAllTimers();
    state = state.copyWith(autoClickEnabled: false);
    _saveGameState();
  }

  Future<void> resetGameState() async {
    _stopAllTimers();
    state = GameState.initial();
    await _saveGameState();
  }

  @override
  void dispose() {
    _stopAllTimers();
    super.dispose();
  }
}

final gameProvider = StateNotifierProvider<GameNotifier, GameState>((ref) {
  return GameNotifier();
});
