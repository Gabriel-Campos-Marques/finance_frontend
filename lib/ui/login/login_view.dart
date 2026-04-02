import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:finance_frontend/core/routes/i_app_navigator.dart';
import 'package:finance_frontend/ui/login/login_viewmodel.dart';
import 'package:finance_frontend/core/theme/app_theme.dart';

class LoginView extends StatefulWidget {
  final IAppNavigator navigator;
  const LoginView({required this.navigator, super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Injeta o Navigator na ViewModel no início da montagem
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LoginViewModel>().setNavigator(widget.navigator);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Consumer<LoginViewModel>(
              builder: (context, viewModel, child) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.account_balance_wallet, size: 80, color: AppTheme.myPrimaryColor),
                    const SizedBox(height: 24),
                    Text(
                      'Sistema Financeiro',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
                    ),
                    const SizedBox(height: 40),
                    if (viewModel.errorMessage != null)
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: AppTheme.myErrorColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.myErrorColor),
                        ),
                        child: Text(
                          viewModel.errorMessage!,
                          style: const TextStyle(color: AppTheme.myErrorColor),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    TextField(
                      controller: _usernameController,
                      decoration: const InputDecoration(labelText: 'Usuário', prefixIcon: Icon(Icons.person)),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Senha', prefixIcon: Icon(Icons.lock)),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: viewModel.isLoading
                          ? null
                          : () => viewModel.login(_usernameController.text, _passwordController.text),
                      child: viewModel.isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2),
                            )
                          : const Text('ENTRAR'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
