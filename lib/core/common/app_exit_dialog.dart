import 'package:music_beats/export/export.dart';

class AppExitDialog {
  static Future<bool> showCloseDialog(BuildContext context) async {
    final shouldClose = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Close App'),
        content: const Text('Are you sure close this app'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ok'),
          ),
        ],
      ),
    );
    return shouldClose ?? false;
  }
}
