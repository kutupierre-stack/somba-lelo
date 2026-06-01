import '../../../shared/models/user_profile.dart';

abstract class AuthRepository {
  Future<AuthResult> signIn({required String email, required String password});

  Future<AuthResult> signUp({
    required String email,
    required String password,
    required String displayName,
  });

  Future<void> signOut();

  Future<UserProfile?> getCurrentUser();
}
