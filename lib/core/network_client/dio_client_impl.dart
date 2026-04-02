import 'package:dio/dio.dart';
import 'package:finance_frontend/core/constants/api_constants.dart';
import 'i_http_client.dart';
import 'failures.dart';

class DioClientImpl implements IHttpClient {
  late final Dio _dio;

  DioClientImpl() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      contentType: 'application/json',
    ));
    _dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    
    // TODO: Adicionar Interceptor para JWT após injeção do SharedPrefs
  }

  void addInterceptor(Interceptor interceptor) {
      _dio.interceptors.add(interceptor);
  }

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<dynamic> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.post(path, data: data, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<dynamic> put(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.put(path, data: data, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<dynamic> delete(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.delete(path, data: data, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Failure _handleDioError(DioException error) {
    if (error.response?.statusCode == 401) {
      return UnauthorizedFailure(message: 'Não autorizado. Faça login novamente.');
    } else if (error.response?.statusCode != null) {
      return ServerFailure(message: error.response?.data?['detail'] ?? 'Erro no servidor. (${error.response?.statusCode})');
    } else if (error.type == DioExceptionType.connectionTimeout || error.type == DioExceptionType.receiveTimeout) {
       return NetworkFailure(message: 'Tempo de conexão esgotado. Verifique sua internet.');
    }
    return NetworkFailure(message: 'Erro de rede: ${error.message}');
  }
}
