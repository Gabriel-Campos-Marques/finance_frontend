class ApiConstants {
  static const String baseUrl = 'http://127.0.0.1:8000/api'; // Ajuste conforme seu backend
  
  static const String loginEndpoint = '/auth/token/';
  static const String refreshEndpoint = '/auth/token/refresh/';
  
  static const String accountsEndpoint = '/accounts/';
  static const String creditCardsEndpoint = '/credit-cards/';
  static const String categoriesEndpoint = '/categories/';
  static const String transactionsEndpoint = '/transactions/';
  static const String budgetsEndpoint = '/budgets/';
}
