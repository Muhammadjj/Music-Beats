/// Network Providers
/// Riverpod providers for network services

part of '../export.dart';

// Token provider (moved from separate file)
class TokenState {
  const TokenState({this.token, this.isExpired = false});

  final String? token;
  final bool isExpired;

  TokenState copyWith({String? token, bool? isExpired}) =>
      TokenState(token: token, isExpired: isExpired ?? this.isExpired);

  bool get hasValidToken => token != null && token!.isNotEmpty && !isExpired;
}

/// Modern Notifier-based implementation
class TokenNotifier extends Notifier<TokenState> {
  @override
  TokenState build() {
    _loadToken();
    return const TokenState();
  }

  void _loadToken() {
    if (AppSharedPreferences.hasPrefs) {
      final token = AppSharedPreferences.getAuthToken();
      if (token != null) {
        state = TokenState(token: token);
      }
    }
  }

  Future<void> setToken(String? token) async {
    if (token != null && token.isNotEmpty) {
      await AppSharedPreferences.saveAuthToken(token);
      state = TokenState(token: token);
    } else {
      if (AppSharedPreferences.hasPrefs) {
        await AppSharedPreferences.clearUserData();
      }
      state = const TokenState();
    }
  }

  void markTokenExpired() {
    state = state.copyWith(isExpired: true);
  }

  Future<void> clearToken() async {
    await AppSharedPreferences.clearUserData();
    state = const TokenState();
  }

  void refresh() => _loadToken();
}

/// Provider for TokenNotifier
final tokenProvider = NotifierProvider<TokenNotifier, TokenState>(
  TokenNotifier.new,
);

/// Dio instance provider - reactive to base URL changes
final dioProvider = Provider<Dio>((ref) {
  // Watch for base URL changes
  final baseUrl = AppSharedPreferences.getLocalServerUrl();
  // final crypt = CryptLib();

  // // final key = CryptLib.sha256("mysecret", 16);
  // // final iv = "edusofts";
  const apiKey = "wRkXRQW/W+8jlusCn4oJGA==";
  const hereMyWayKey = "8uPMXhIW1CxOn/fXgXJF3JapeIhpgyPrx4xIBXslY2E=";

  return Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: NetworkConfig.connectTimeout,
      receiveTimeout: NetworkConfig.receiveTimeout,
      sendTimeout: NetworkConfig.sendTimeout,
      headers: {
        NetworkConstants.contentTypeHeader: NetworkConstants.jsonContentType,
        NetworkConstants.acceptHeader: NetworkConstants.jsonContentType,
        "HereMyWay": hereMyWayKey,
        "ApiKey": apiKey,
      },
    ),
  );
});

/// Token interceptor provider
final tokenInterceptorProvider = Provider<TokenInterceptor>((ref) {
  return TokenInterceptor(ref, GlobalKey<NavigatorState>());
});

/// API service provider
final apiServiceProvider = Provider<ApiService>((ref) {
  final dio = ref.watch(dioProvider);
  final tokenInterceptor = ref.watch(tokenInterceptorProvider);
  return ApiService.create(dio, tokenInterceptor: tokenInterceptor);
});

/// Network helper provider
final networkHelperProvider = Provider<NetworkHelper>((ref) {
  return NetworkHelper(baseUrl: NetworkConfig.baseUrl);
});
