import '../../../core/data/mock_data.dart';
import '../../../shared/models/user_profile.dart';
import '../domain/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  UserProfile? _currentUser;

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (password.length < 6) {
      throw Exception('Mot de passe invalide (min. 6 caractères en mode démo)');
    }
    _currentUser = MockData.demoUser.copyWithEmail(email);
    return AuthResult(user: _currentUser!, accessToken: 'mock-token-demo');
  }

  @override
  Future<AuthResult> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    _currentUser = UserProfile(
      id: 'new-${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      displayName: displayName,
      role: 'buyer',
    );
    return AuthResult(user: _currentUser!, accessToken: 'mock-token-new');
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
  }

  @override
  Future<UserProfile?> getCurrentUser() async => _currentUser;
}

extension on UserProfile {
  UserProfile copyWithEmail(String email) => UserProfile(
        id: id,
        email: email,
        displayName: displayName,
        photoUrl: photoUrl,
        role: role,
        phone: phone,
      );
}
