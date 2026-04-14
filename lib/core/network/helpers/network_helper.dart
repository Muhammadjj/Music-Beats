/// Network Helper
/// Basic Dio wrapper for simple network operations

part of '../export.dart';

class NetworkHelper {
  //! Constructor with baseUrl
  NetworkHelper({required String baseUrl}) : _dio = _configureDio(baseUrl);

  late final Dio _dio;

  // Public helper to create a configured Dio for a given baseUrl
  static Dio createConfiguredDio(String baseUrl) => _configureDio(baseUrl);

  //  ! Configuring Dio
  static Dio _configureDio(String baseUrl) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: NetworkConstants.connectTimeout,
        receiveTimeout: NetworkConstants.receiveTimeout,
        sendTimeout: NetworkConstants.sendTimeout,
      ),
    );

    // ! This is useful for debugging and development purposes
    final logInterceptor = InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) {
          debugPrint('🚀 Request: ${options.method} ${options.path}');
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          debugPrint(
            '✅ Response: ${response.statusCode} ${response.requestOptions.path}',
          );
        }
        return handler.next(response);
      },
      onError: (error, handler) {
        if (kDebugMode) {
          debugPrint(
            '❌ Error: ${error.response?.statusCode} ${error.requestOptions.path}',
          );
        }
        ErrorHandler.handle(error).failure!;
        return handler.next(error);
      },
    );
    dio.interceptors.add(logInterceptor);

    return dio;
  }

  // ! Using this method to make a (Get)
  Future<Response<dynamic>> get({
    required String endPoint,
    Map<String, dynamic>? params,
  }) async {
    return _dio.get<dynamic>(endPoint, queryParameters: params);
  }

  // ! Using this method to make a (Post)
  Future<Response<dynamic>> post({
    required String endPoint,
    Map<String, dynamic>? params,
    Map<String, dynamic>? queryParams,
  }) async {
    return _dio.post<dynamic>(
      endPoint,
      data: params,
      queryParameters: queryParams,
    );
  }

  // ! Using this method to make a (Put)
  Future<Response<dynamic>> put({
    required String endPoint,
    Map<String, dynamic>? params,
  }) async {
    return _dio.put<dynamic>(endPoint, data: params);
  }

  // ! Using this method to make a (Delete)
  Future<Response<dynamic>> delete({
    required String endPoint,
    Map<String, dynamic>? params,
    Map<String, dynamic>? queryParams,
  }) async {
    return _dio.delete<dynamic>(
      endPoint,
      data: params,
      queryParameters: queryParams,
    );
  }

  // ! Using this method to make a (Patch)
  Future<Response<dynamic>> patch({
    required String endPoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
  }) async {
    return _dio.patch(
      endPoint,
      data: data,
      queryParameters: queryParams,
    );
  }
}
