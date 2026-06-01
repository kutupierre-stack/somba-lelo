import '../../../core/network/api_client.dart';
import '../../../shared/models/user_profile.dart';
import '../domain/auth_repository.dart';

/// Implémentation HTTP — chemins à valider avec l'équipe API / chargé connexion.
class ApiAuthRepository implements AuthRepository {
  ApiAuthRepository(this._client);

  final ApiClient _client;

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    return _parseAuthResponse(response.data!);
  }

  @override
  Future<AuthResult> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      '/auth/register',
      data: {
        'email': email,
        'password': password,
        'displayName': displayName,
        'role': 'buyer',
      },
    );
    return _parseAuthResponse(response.data!);
  }

  @override
  Future<void> signOut() async {
    try {
      await _client.post<void>('/auth/logout');
    } catch (_) {
      // Ignorer si l'API n'expose pas encore logout
    }
  }

  @override
  Future<UserProfile?> getCurrentUser() async {
    final response = await _client.get<Map<String, dynamic>>('/auth/me');
    final data = response.data;
    if (data == null) return null;
    final userJson = data['user'] ?? data;
    return UserProfile.fromJson(Map<String, dynamic>.from(userJson as Map));
  }

  AuthResult _parseAuthResponse(Map<String, dynamic> data) {
    final token = data['accessToken']?.toString() ??
        data['token']?.toString() ??
        '';
    final userJson = data['user'] ?? data;
    return AuthResult(
      accessToken: token,
      user: UserProfile.fromJson(Map<String, dynamic>.from(userJson as Map)),
    );
  }
}
