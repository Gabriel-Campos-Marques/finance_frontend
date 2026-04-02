import 'package:flutter/material.dart';
import 'package:finance_frontend/core/routes/i_app_navigator.dart';
import 'package:finance_frontend/domain/usecases/login_use_case.dart';
import 'package:finance_frontend/core/network_client/failures.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  late IAppNavigator _navigator;

  LoginViewModel(this._loginUseCase);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void setNavigator(IAppNavigator navigator) {
    _navigator = navigator;
  }

  Future<void> login(String username, String password) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final user = await _loginUseCase(username, password);
      if (user != null && user.isAuthenticated) {
        _navigator.go('/dashboard');
      }
    } on Failure catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = 'Ocorreu um erro inesperado: $e';
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
