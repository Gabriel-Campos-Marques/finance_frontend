import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:finance_frontend/core/di/dependency_injection.dart';
import 'package:finance_frontend/core/theme/app_theme.dart';
import 'package:finance_frontend/core/routes/app_router.dart';
import 'package:finance_frontend/domain/repositories/i_auth_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPrefs = await SharedPreferences.getInstance();

  runApp(
    DependencyInjection(
      sharedPreferences: sharedPrefs,
      child: const FinanceApp(),
    ),
  );
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Pegar o repositório para o router avaliar
    final authRepo = context.read<IAuthRepository>();
    final goRouter = AppRouter(authRepository: authRepo).router;

    return MaterialApp.router(
      title: 'Sistema Financeiro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark, // Focado em modo escuro estilo Fintech
      routerConfig: goRouter,
    );
  }
}
