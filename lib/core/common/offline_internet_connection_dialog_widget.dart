part of 'common.dart';

class OfflineConnectivityDialog extends StatefulWidget {
  const OfflineConnectivityDialog({required this.onCheckConnection, super.key});

  final Future<bool> Function() onCheckConnection;

  @override
  State<OfflineConnectivityDialog> createState() =>
      _OfflineConnectivityDialogState();
}

class _OfflineConnectivityDialogState extends State<OfflineConnectivityDialog> {
  bool _isChecking = false;
  String? _feedbackMessage;

  Future<void> _handleCheckConnection() async {
    if (_isChecking) {
      return;
    }

    setState(() {
      _isChecking = true;
      _feedbackMessage = null;
    });

    final isOnline = await widget.onCheckConnection();

    if (!mounted) {
      return;
    }

    setState(() {
      _isChecking = false;
      if (!isOnline) {
        _feedbackMessage = 'Still offline. Please check your connection.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colorScheme.error.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                LucideIcons.wifiOff,
                color: colorScheme.error,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'No internet connection',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please turn on Wi-Fi or mobile data to continue using Music Beats.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.82),
              ),
            ),
            if (_feedbackMessage != null) ...[
              const SizedBox(height: 10),
              Text(
                _feedbackMessage!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isChecking ? null : _handleCheckConnection,
                icon: _isChecking
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.network_check_rounded),
                label: Text(
                  _isChecking ? 'Checking...' : 'Check again',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
