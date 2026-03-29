import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:music_beats/core/common/common.dart';
import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/core/theme/app_theme_config.dart';

// Import theme constants

part './providers/theme_provider.dart';
part 'configs/dark_theme_config.dart';
part 'configs/dynamic_theme_config.dart';
part 'configs/light_theme_config.dart';
part 'constants/theme_constants.dart';
part 'helpers/google_fonts_helper.dart';
part 'palettes/prebuilt_palettes.dart';
part 'widgets/color_picker_dialog.dart';
