import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/player_profile.dart';
import '../models/game_state.dart';

class LocalStorage {
  static const String _profileKey = 'player_profile';
  static const String _gameStateKey = 'game_state';

  Future<void> saveProfile(PlayerProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  Future<PlayerProfile?> loadProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final profileJson = prefs.getString(_profileKey);
      if (profileJson != null) {
        return PlayerProfile.fromJson(
          jsonDecode(profileJson) as Map<String, dynamic>,
        );
      }
    } catch (e) {
      print('Erreur lors du chargement du profil: $e');
    }
    return null;
  }

  Future<void> saveGameState(GameState gameState) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_gameStateKey, jsonEncode(gameState.toJson()));
  }

  Future<GameState?> loadGameState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final gameStateJson = prefs.getString(_gameStateKey);
      if (gameStateJson != null) {
        return GameState.fromJson(
          jsonDecode(gameStateJson) as Map<String, dynamic>,
        );
      }
    } catch (e) {
      print('Erreur lors du chargement du game state: $e');
    }
    return null;
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileKey);
    await prefs.remove(_gameStateKey);
  }
}
