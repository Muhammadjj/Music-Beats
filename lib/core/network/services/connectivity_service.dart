import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:music_beats/export/export.dart';

/// Global connectivity listener that shows at most one offline snackbar
/// across the entire application.
class ConnectivityService {
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  static final ConnectivityService _instance = ConnectivityService._internal();

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  bool _isOfflineSnackBarVisible = false;
  bool? _lastIsOnline;

  //! Starts listening to connectivity changes.
  void start() {
    if (_subscription != null) {
      return;
    }

    _subscription = _connectivity.onConnectivityChanged.listen(
      _onConnectivityChanged,
    );

    _emitInitialConnectivityState();
  }

  //! Stops listening to connectivity changes.
  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  Future<void> _emitInitialConnectivityState() async {
    final result = await _connectivity.checkConnectivity();
    _onConnectivityChanged(result);
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    final isOnline = results.any((item) => item != ConnectivityResult.none);

    //! Avoid repeated dialog operations for duplicate stream events.
    if (_lastIsOnline == isOnline) {
      return;
    }

    _lastIsOnline = isOnline;

    if (isOnline) {
      _hideOfflineSnackBarAndShowRestored();
      return;
    }

    _showOfflineSnackBar();
  }

  void _showOfflineSnackBar() {
    if (_isOfflineSnackBarVisible) {
      return;
    }

    final messenger = NavigationHelper.scaffoldState.currentState;
    if (messenger == null) {
      return;
    }

    _isOfflineSnackBarVisible = true;

    messenger.showSnackBar(
      const SnackBar(
        content: Text('No internet connection'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(days: 1),
        dismissDirection: DismissDirection.none,
      ),
    );
  }

  void _hideOfflineSnackBarAndShowRestored() {
    if (!_isOfflineSnackBarVisible) {
      return;
    }

    final messenger = NavigationHelper.scaffoldState.currentState;
    if (messenger == null) {
      return;
    }

    _isOfflineSnackBarVisible = false;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Internet connection restored'),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
  }
}
