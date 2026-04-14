/// Network Core Module
/// This file provides a unified interface for all network-related functionality
/// Import this single file to access all network features
library;

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/core/network/app_network_config.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

// Import network constants and configurations

part 'configs/network_config.dart';
part 'constants/network_constants.dart';
part 'enums/network_enums.dart';
part 'handlers/error_handler.dart';
part 'helpers/network_helper.dart';
part 'interceptors/token_interceptor.dart';
part 'models/failure.dart';
part 'models/network_response.dart';
part 'providers/network_providers.dart';
part 'services/api_service.dart';
part 'services/dio_service.dart';
part 'utils/network_utils.dart';
