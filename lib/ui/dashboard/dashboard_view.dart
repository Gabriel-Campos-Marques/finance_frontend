import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:finance_frontend/domain/repositories/i_auth_repository.dart';
import 'package:finance_frontend/core/routes/i_app_navigator.dart';

class DashboardView extends StatefulWidget {
  final IAppNavigator navigator;
  const DashboardView({required this.navigator, super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int _selectedIndex = 0;

  void _onLogout() async {
    await context.read<IAuthRepository>().logout();
    widget.navigator.replace('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.account_balance_outlined),
                selectedIcon: Icon(Icons.account_balance),
                label: Text('Contas'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.credit_card_outlined),
                selectedIcon: Icon(Icons.credit_card),
                label: Text('Cartões'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.list_alt_outlined),
                selectedIcon: Icon(Icons.list_alt),
                label: Text('Categorias'),
              ),
            ],
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: _onLogout,
                    tooltip: 'Sair',
                  ),
                ),
              ),
            ),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _buildBody(),
          )
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return const Center(child: Text('Resumo Financeiro e Gráficos'));
      case 1:
        return const Center(child: Text('Gerenciamento de Contas'));
      case 2:
        return const Center(child: Text('Gerenciamento de Cartões de Crédito'));
      case 3:
        return const Center(child: Text('Listagem e Regras de Categorias'));
      default:
        return const SizedBox.shrink();
    }
  }
}
