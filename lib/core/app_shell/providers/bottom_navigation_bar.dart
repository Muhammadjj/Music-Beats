part of '../export.dart';

final StateProviderFamily<int, String> bottomNavIndexProvider = StateProvider
    .autoDispose
    .family<int, String>((ref, key) => 0);
