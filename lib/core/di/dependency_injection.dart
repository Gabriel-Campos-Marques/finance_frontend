import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:finance_frontend/core/network_client/dio_client_impl.dart';
import 'package:finance_frontend/core/network_client/i_http_client.dart';
import 'package:finance_frontend/data/repositories/auth_repository_impl.dart';
import 'package:finance_frontend/domain/repositories/i_auth_repository.dart';
import 'package:finance_frontend/domain/usecases/login_use_case.dart';
import 'package:finance_frontend/ui/login/login_viewmodel.dart';

class DependencyInjection extends StatelessWidget {
  final Widget child;
  final SharedPreferences sharedPreferences;

  const DependencyInjection({required this.child, required this.sharedPreferences, super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Infra
        Provider<SharedPreferences>.value(value: sharedPreferences),
        Provider<IHttpClient>(create: (_) => DioClientImpl()),
        
        // Repositories
        Provider<IAuthRepository>(
          create: (context) => AuthRepositoryImpl(
            context.read<IHttpClient>(),
            context.read<SharedPreferences>(),
          ),
        ),

        // UseCases
        Provider<LoginUseCase>(create: (context) => LoginUseCase(context.read<IAuthRepository>())),

        // ViewModels
        ChangeNotifierProvider<LoginViewModel>(
          create: (context) => LoginViewModel(
            context.read<LoginUseCase>(),
          ),
        )
      ],
      child: child,
    );
  }
}
