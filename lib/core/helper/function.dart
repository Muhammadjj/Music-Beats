import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/models/favorite_song_model.dart';
import 'package:music_beats/firebase_options.dart';
import 'package:shared_preferences/shared_preferences.dart';

dynamic initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  // => Initialize Box
  await Hive.initFlutter();

  ///****************************************************************** */
  //! ✅ Register Adapters (FavoriteSongModel) Hive adapters [1]
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(FavoriteSongModelAdapter());
  }
  await Hive.openBox<FavoriteSongModel>('favorites_box');

  // ! Load environment variables from .env file (e.g. API keys)
  await dotenv.load(fileName: '.env');
  // ! Initialize Firebase with platform-specific options
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ! Initialize SharedPreferences once for whole app lifecycle
  final prefs = await SharedPreferences.getInstance();
  AppSharedPreferences.setPrefs(prefs);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}
