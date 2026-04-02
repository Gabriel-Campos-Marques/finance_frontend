class UserEntity {
  final String accessToken;
  final String refreshToken;

  UserEntity({
    required this.accessToken,
    required this.refreshToken,
  });

  bool get isAuthenticated => accessToken.isNotEmpty && refreshToken.isNotEmpty;
}
