/// API Service
/// Abstract service interface for network operations

part of '../export.dart';

abstract class ApiService {
  /// GET request
  Future<Either<Failure, T>> get<T>(
    String path, {
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  });

  /// POST request
  Future<Either<Failure, T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  });

  /// PUT request
  Future<Either<Failure, T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  });

  /// PATCH request
  Future<Either<Failure, T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  });

  /// DELETE request
  Future<Either<Failure, T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
  });

  /// Factory to create a Dio-backed implementation
  factory ApiService.create(Dio dio, {Interceptor? tokenInterceptor}) =>
      DioApiService(dio, tokenInterceptor: tokenInterceptor);
}
