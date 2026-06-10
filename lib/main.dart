import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:music_beats/app/music_app.dart';
import 'package:music_beats/core/helper/function.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/generated/codegen_loader.g.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ! Initialize all necessary services.
  await initializeApp();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('ur', 'PK'),
        Locale('ar', 'SA'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      startLocale: const Locale('en', 'US'),
      saveLocale: true,
      useFallbackTranslationsForEmptyResources: true,
      assetLoader: const CodegenLoader(),
      child: const ProviderScope(child: MusicBeats()),
    ),
  );
}
