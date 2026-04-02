import 'package:finance_frontend/core/network_client/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/i_auth_repository.dart';

class LoginUseCase {
  final IAuthRepository _repository;

  LoginUseCase(this._repository);

  Future<UserEntity?> call(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      throw ServerFailure(message: 'Usuário e senha são obrigatórios.');
    }
    
    // Todas as regras de negócio de validações prévias podem entrar aqui
    return await _repository.login(username, password);
  }
}
