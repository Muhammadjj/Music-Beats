import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/skelton/bottom_bar_music_app.dart';

class MusicBeats extends StatelessWidget {
  const MusicBeats({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'Music Beats',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const BottomBarMusicApp(),
      ),
    );
  }
}
