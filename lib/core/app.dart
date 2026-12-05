import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import 'app_settings.dart';
import 'app_sound.dart';
import '../screens/lock_gate.dart';
import 'app_theme.dart';

class AnkdharaColors {
  static const pearl = Color(0xFFFFFFFF);
  static const cream = Color(0xFFFFFFFF); // pure white (was beige)
  static const gold = Color(0xFFB8860B);
  static const goldLight = Color(0xFFD4AF37);
  static const ink = Color(0xFF2B2418);
  static const goldLine = Color(0x55B8860B);
}

class CheiroApp extends StatelessWidget {
  const CheiroApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AnkdharaColors.gold,
      brightness: Brightness.light,
    ).copyWith(
      primary: AnkdharaColors.gold,
      onPrimary: Colors.white,
      secondary: AnkdharaColors.goldLight,
      surface: AnkdharaColors.pearl,
      surfaceTint: Colors.transparent,
      surfaceDim: AnkdharaColors.pearl,
      surfaceBright: AnkdharaColors.pearl,
      surfaceContainerLowest: AnkdharaColors.pearl,
      surfaceContainerLow: AnkdharaColors.pearl,
      surfaceContainer: AnkdharaColors.pearl,
      surfaceContainerHigh: AnkdharaColors.pearl,
      surfaceContainerHighest: AnkdharaColors.pearl,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
    );

    final text = base.textTheme
        .apply(
          bodyColor: AnkdharaColors.ink,
          displayColor: AnkdharaColors.ink,
        )
        .copyWith(
          headlineMedium: base.textTheme.headlineMedium?.copyWith(
            fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
            fontWeight: FontWeight.w700,
            color: AnkdharaColors.ink,
          ),
          headlineSmall: base.textTheme.headlineSmall?.copyWith(
            fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
            fontWeight: FontWeight.w700,
            color: AnkdharaColors.ink,
          ),
          titleLarge: base.textTheme.titleLarge?.copyWith(
            fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
            fontWeight: FontWeight.w600,
            color: AnkdharaColors.ink,
          ),
        );

    return AppLang(
      settings: AppSettings.instance,
      child: MaterialApp(
        title: 'Ank Dhara',
        debugShowCheckedModeBanner: false,
        builder: (context, child) => ListenableBuilder(
          listenable: AppSettings.instance,
          builder: (context, _) => Directionality(
            textDirection: AppSettings.instance.rtl
                ? TextDirection.rtl
                : TextDirection.ltr,
            child:
                AppThemeLayer(child: TapSound(child: LockGate(child: child))),
          ),
        ),
        theme: base.copyWith(
          textTheme: text,
          scaffoldBackgroundColor: AnkdharaColors.pearl,
          appBarTheme: AppBarTheme(
            backgroundColor: AnkdharaColors.pearl,
            surfaceTintColor: Colors.transparent,
            scrolledUnderElevation: 0,
            foregroundColor: AnkdharaColors.ink,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: const TextStyle(
              fontFamily: 'Crimson',
            fontFamilyFallback: const ['NotoDeva'],
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AnkdharaColors.ink,
            ),
          ),
          cardTheme: const CardThemeData(
            elevation: 2,
            shadowColor: Color(0x33B8860B),
            margin: EdgeInsets.zero,
            color: Colors.white,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(22)),
              side: BorderSide(color: AnkdharaColors.goldLine),
            ),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: AnkdharaColors.gold,
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AnkdharaColors.goldLine),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AnkdharaColors.goldLine),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide:
                  const BorderSide(color: AnkdharaColors.gold, width: 1.6),
            ),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
