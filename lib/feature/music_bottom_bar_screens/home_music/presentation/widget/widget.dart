import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jiosaavn/jiosaavn.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/core/service/audio_player_provider/audio_service_provider.dart';
import 'package:music_beats/core/shared/music_item_model.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/datasources/billboard_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/home_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/notifiers_providers/home_state.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/providers/billboard_providers.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';
import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';

part 'billboard_hot_100_widget.dart';
part 'home_carousel_card_widget.dart';
part 'home_widgets.dart';
