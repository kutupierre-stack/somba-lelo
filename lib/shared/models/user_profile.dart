class UserProfile {
  const UserProfile({
    required this.id,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.role = 'buyer',
    this.phone,
  });

  final String id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final String role;
  final String? phone;

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id']?.toString() ?? json['uid']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      displayName: json['displayName']?.toString(),
      photoUrl: json['photoUrl']?.toString() ?? json['photoURL']?.toString(),
      role: json['role']?.toString() ?? 'buyer',
      phone: json['phone']?.toString(),
    );
  }
}

class AuthResult {
  const AuthResult({
    required this.user,
    required this.accessToken,
  });

  final UserProfile user;
  final String accessToken;
}
