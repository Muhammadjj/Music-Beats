/// Dio API Service
/// Concrete implementation of ApiService using Dio

part of '../export.dart';

class DioApiService implements ApiService {
  DioApiService(this._dio, {this.tokenInterceptor}) {
    // basic sane defaults
    _dio.options.receiveDataWhenStatusError = true;

    // Add token interceptor if provided
    if (tokenInterceptor != null) {
      _dio.interceptors.add(tokenInterceptor!);
    }

    // Add debug logging in development
    if (kDebugMode) {
      _dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            debugPrint(
              '[API] → ${options.method} ${options.baseUrl}${options.path}',
            );
            return handler.next(options);
          },
          onResponse: (response, handler) {
            debugPrint(
              '[API] ← ${response.statusCode} ${response.requestOptions.path}',
            );
            return handler.next(response);
          },
          onError: (err, handler) {
            final failure = ErrorHandler.handle(err).failure;
            debugPrint('[API] ⨯ ${failure?.code} ${failure?.message}');
            return handler.next(err);
          },
        ),
      );
    }
  }

  final Dio _dio;
  final Interceptor? tokenInterceptor;

  @override
  Future<Either<Failure, T>> get<T>(
    String path, {
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final res = await _dio.get<dynamic>(
        path,
        queryParameters: query,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return Right(_decode(res, decoder));
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e).failure!);
    } catch (e) {
      return Left(NetworkResponse.DEFAULT.getMessage());
    }
  }

  @override
  Future<Either<Failure, T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final res = await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: query,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return Right(_decode(res, decoder));
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e).failure!);
    } catch (_) {
      return Left(NetworkResponse.DEFAULT.getMessage());
    }
  }

  @override
  Future<Either<Failure, T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final res = await _dio.put<dynamic>(
        path,
        data: data,
        queryParameters: query,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return Right(_decode(res, decoder));
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e).failure!);
    } catch (_) {
      return Left(NetworkResponse.DEFAULT.getMessage());
    }
  }

  @override
  Future<Either<Failure, T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final res = await _dio.patch<dynamic>(
        path,
        data: data,
        queryParameters: query,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return Right(_decode(res, decoder));
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e).failure!);
    } catch (_) {
      return Left(NetworkResponse.DEFAULT.getMessage());
    }
  }

  @override
  Future<Either<Failure, T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    T Function(dynamic data)? decoder,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final res = await _dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: query,
        options: options,
        cancelToken: cancelToken,
      );
      return Right(_decode(res, decoder));
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e).failure!);
    } catch (_) {
      return Left(NetworkResponse.DEFAULT.getMessage());
    }
  }

  T _decode<T>(Response<dynamic> res, T Function(dynamic data)? decoder) {
    if (decoder == null) {
      // if T is Response, return raw
      if (T == Response) return res as T;
      // otherwise assume body is already the right type
      return res.data as T;
    }
    return decoder(res.data);
  }
}
