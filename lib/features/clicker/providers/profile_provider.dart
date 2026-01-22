import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/player_profile.dart';
import '../data/local_storage.dart';

class ProfileNotifier extends StateNotifier<AsyncValue<PlayerProfile>> {
  final LocalStorage _storage = LocalStorage();

  ProfileNotifier() : super(const AsyncValue.loading()) {
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      state = const AsyncValue.loading();
      final profile = await _storage.loadProfile();
      state = AsyncValue.data(
        profile ?? PlayerProfile.defaultProfile(),
      );
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> updateUsername(String username) async {
    if (state.value == null) return;

    try {
      final newProfile = state.value!.copyWith(username: username);
      await _storage.saveProfile(newProfile);
      state = AsyncValue.data(newProfile);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> resetProfile() async {
    try {
      final defaultProfile = PlayerProfile.defaultProfile();
      await _storage.saveProfile(defaultProfile);
      state = AsyncValue.data(defaultProfile);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}

final profileProvider =
    StateNotifierProvider<ProfileNotifier, AsyncValue<PlayerProfile>>((ref) {
  return ProfileNotifier();
});
