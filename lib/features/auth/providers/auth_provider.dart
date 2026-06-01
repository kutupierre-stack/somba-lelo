import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/providers/repository_providers.dart';
import '../../../shared/models/user_profile.dart';
import '../domain/auth_repository.dart';

final currentUserProvider =
    NotifierProvider<CurrentUserNotifier, UserProfile?>(CurrentUserNotifier.new);

class CurrentUserNotifier extends Notifier<UserProfile?> {
  @override
  UserProfile? build() => null;

  AuthRepository get _repo => ref.read(authRepositoryProvider);

  Future<void> restoreSession() async {
    try {
      state = await _repo.getCurrentUser();
    } catch (_) {
      state = null;
    }
  }

  Future<void> signIn(String email, String password) async {
    final result = await _repo.signIn(email: email, password: password);
    ref.read(authTokenProvider.notifier).setToken(result.accessToken);
    state = result.user;
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final result = await _repo.signUp(
      email: email,
      password: password,
      displayName: displayName,
    );
    ref.read(authTokenProvider.notifier).setToken(result.accessToken);
    state = result.user;
  }

  Future<void> signOut() async {
    await _repo.signOut();
    ref.read(authTokenProvider.notifier).clear();
    state = null;
  }
}

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(currentUserProvider) != null;
});
