part of '../export.dart';

class TokenInterceptor extends Interceptor {
  TokenInterceptor(this.ref, this.navigatorKey);

  final Ref ref; // ✅ Fixed type
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _handleTokenExpiry();
    }
    super.onError(err, handler);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final tokenState = ref.read(tokenProvider);
    final token = tokenState.token;

    if (token != null && token.isNotEmpty) {
      // Note: JWT decoder removed to avoid extra dependency
      // You can add it back if needed
      options.headers['Authorization'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }

  void _handleTokenExpiry() {
    ref.read(tokenProvider.notifier).clearToken();

    final context = navigatorKey.currentContext;
    if (context != null) {
      // Optionally navigate to login or show dialog
      // Navigator.pushNamedAndRemoveUntil(
      //   context,
      //   RoutesName.loginScreen,
      //   (Route<dynamic> route) => false,
      // );
    }
  }
}
