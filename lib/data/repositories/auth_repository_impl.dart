import 'package:finance_frontend/data/models/auth_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:finance_frontend/core/constants/api_constants.dart';
import 'package:finance_frontend/core/network_client/i_http_client.dart';
import 'package:finance_frontend/domain/entities/user_entity.dart';
import 'package:finance_frontend/domain/repositories/i_auth_repository.dart';

class AuthRepositoryImpl implements IAuthRepository {
  final IHttpClient _httpClient;
  final SharedPreferences _prefs;

  static const String _accessKey = 'access_token';
  static const String _refreshKey = 'refresh_token';

  AuthRepositoryImpl(this._httpClient, this._prefs);

  @override
  Future<UserEntity?> login(String username, String password) async {
    final payload = LoginRequestModel(
      username: username,
      password: password,
    ).toJson();
    final response = await _httpClient.post(
      ApiConstants.loginEndpoint,
      data: payload,
    );

    final tokenModel = TokenModel.fromJson(response);

    await _saveTokens(tokenModel.access, tokenModel.refresh);

    return UserEntity(
      accessToken: tokenModel.access,
      refreshToken: tokenModel.refresh,
    );
  }

  @override
  Future<UserEntity?> fetchSession() async {
    final access = _prefs.getString(_accessKey);
    final refresh = _prefs.getString(_refreshKey);

    if (access != null && refresh != null && access.isNotEmpty) {
      return UserEntity(accessToken: access, refreshToken: refresh);
    }
    return null;
  }

  @override
  Future<void> logout() async {
    await _prefs.remove(_accessKey);
    await _prefs.remove(_refreshKey);
  }

  Future<void> _saveTokens(String access, String refresh) async {
    await _prefs.setString(_accessKey, access);
    await _prefs.setString(_refreshKey, refresh);
  }
}
