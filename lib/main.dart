import 'dart:ui' show PlatformDispatcher;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/app.dart';
import 'core/app_lock.dart';
import 'core/app_settings.dart';
import 'core/app_style.dart';
import 'core/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // One bad screen or a stray error must never close the whole app.
  FlutterError.onError = (details) {
    if (kDebugMode) FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    if (kDebugMode) debugPrint('Uncaught error: $error');
    return true;
  };
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await AppSettings.instance.load();
  await AppLock.instance.load();
  await AppThemeStore.instance.load();
  await AppStyle.instance.load();
  runApp(const CheiroApp());
}
