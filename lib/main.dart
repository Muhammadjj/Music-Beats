import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:music_beats/app/music_app.dart';
import 'package:music_beats/core/helper/function.dart';
import 'package:music_beats/export/export.dart';

void main() async {
  // ! Initialize all necessary services.
  await initializeApp();
  runApp(const ProviderScope(child: MusicBeats()));
}
