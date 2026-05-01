import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'package:music_beats/app/music_app.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/models/favorite_song_model.dart';
import 'package:music_beats/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(FavoriteSongModelAdapter());
  }
  await Hive.openBox<FavoriteSongModel>('favorites_box');

  await dotenv.load(fileName: '.env');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // NetworkConfig.initializeWithAppConfig();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const ProviderScope(child: MusicBeats()));
  });
}
