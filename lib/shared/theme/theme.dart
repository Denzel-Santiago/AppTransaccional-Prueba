import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff755085),
      surfaceTint: Color(0xff755085),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xfff7d8ff),
      onPrimaryContainer: Color(0xff5c396c),
      secondary: Color(0xff755085),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xfff7d8ff),
      onSecondaryContainer: Color(0xff5c396c),
      tertiary: Color(0xff6c538c),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xffeedcff),
      onTertiaryContainer: Color(0xff533b72),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfffff7fc),
      onSurface: Color(0xff1e1a1f),
      onSurfaceVariant: Color(0xff4c444d),
      outline: Color(0xff7d747e),
      outlineVariant: Color(0xffcec3cd),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff342f34),
      inversePrimary: Color(0xffe3b7f3),
      primaryFixed: Color(0xfff7d8ff),
      onPrimaryFixed: Color(0xff2d0b3d),
      primaryFixedDim: Color(0xffe3b7f3),
      onPrimaryFixedVariant: Color(0xff5c396c),
      secondaryFixed: Color(0xfff7d8ff),
      onSecondaryFixed: Color(0xff2d0b3d),
      secondaryFixedDim: Color(0xffe4b7f3),
      onSecondaryFixedVariant: Color(0xff5c396c),
      tertiaryFixed: Color(0xffeedcff),
      onTertiaryFixed: Color(0xff260d44),
      tertiaryFixedDim: Color(0xffd7bafb),
      onTertiaryFixedVariant: Color(0xff533b72),
      surfaceDim: Color(0xffe1d7df),
      surfaceBright: Color(0xfffff7fc),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffbf1f8),
      surfaceContainer: Color(0xfff5ebf3),
      surfaceContainerHigh: Color(0xffefe5ed),
      surfaceContainerHighest: Color(0xffe9e0e7),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff4a285a),
      surfaceTint: Color(0xff755085),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff855f95),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff4a285a),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff855f95),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff422b60),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff7b629b),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffff7fc),
      onSurface: Color(0xff141015),
      onSurfaceVariant: Color(0xff3b343c),
      outline: Color(0xff585059),
      outlineVariant: Color(0xff736a73),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff342f34),
      inversePrimary: Color(0xffe3b7f3),
      primaryFixed: Color(0xff855f95),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff6b477b),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff855f95),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff6b477b),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff7b629b),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff624981),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffcdc4cb),
      surfaceBright: Color(0xfffff7fc),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffbf1f8),
      surfaceContainer: Color(0xffefe5ed),
      surfaceContainerHigh: Color(0xffe3dae2),
      surfaceContainerHighest: Color(0xffd8cfd6),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff3f1d4f),
      surfaceTint: Color(0xff755085),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff5e3b6e),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff3f1d4f),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff5f3b6e),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff372055),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff563e75),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffff7fc),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff302a32),
      outlineVariant: Color(0xff4e474f),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff342f34),
      inversePrimary: Color(0xffe3b7f3),
      primaryFixed: Color(0xff5e3b6e),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff462456),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff5f3b6e),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff462456),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff563e75),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff3e275d),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffbfb6bd),
      surfaceBright: Color(0xfffff7fc),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff8eef5),
      surfaceContainer: Color(0xffe9e0e7),
      surfaceContainerHigh: Color(0xffdbd2d9),
      surfaceContainerHighest: Color(0xffcdc4cb),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffe3b7f3),
      surfaceTint: Color(0xffe3b7f3),
      onPrimary: Color(0xff442254),
      primaryContainer: Color(0xff5c396c),
      onPrimaryContainer: Color(0xfff7d8ff),
      secondary: Color(0xffe4b7f3),
      onSecondary: Color(0xff442253),
      secondaryContainer: Color(0xff5c396c),
      onSecondaryContainer: Color(0xfff7d8ff),
      tertiary: Color(0xffd7bafb),
      onTertiary: Color(0xff3c255a),
      tertiaryContainer: Color(0xff533b72),
      onTertiaryContainer: Color(0xffeedcff),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff161217),
      onSurface: Color(0xffe9e0e7),
      onSurfaceVariant: Color(0xffcec3cd),
      outline: Color(0xff978e97),
      outlineVariant: Color(0xff4c444d),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe9e0e7),
      inversePrimary: Color(0xff755085),
      primaryFixed: Color(0xfff7d8ff),
      onPrimaryFixed: Color(0xff2d0b3d),
      primaryFixedDim: Color(0xffe3b7f3),
      onPrimaryFixedVariant: Color(0xff5c396c),
      secondaryFixed: Color(0xfff7d8ff),
      onSecondaryFixed: Color(0xff2d0b3d),
      secondaryFixedDim: Color(0xffe4b7f3),
      onSecondaryFixedVariant: Color(0xff5c396c),
      tertiaryFixed: Color(0xffeedcff),
      onTertiaryFixed: Color(0xff260d44),
      tertiaryFixedDim: Color(0xffd7bafb),
      onTertiaryFixedVariant: Color(0xff533b72),
      surfaceDim: Color(0xff161217),
      surfaceBright: Color(0xff3d373d),
      surfaceContainerLowest: Color(0xff110d12),
      surfaceContainerLow: Color(0xff1e1a1f),
      surfaceContainer: Color(0xff231e23),
      surfaceContainerHigh: Color(0xff2d282e),
      surfaceContainerHighest: Color(0xff383339),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xfff4d0ff),
      surfaceTint: Color(0xffe3b7f3),
      onPrimary: Color(0xff381648),
      primaryContainer: Color(0xffab82bb),
      onPrimaryContainer: Color(0xff000000),
      secondary: Color(0xfff4d0ff),
      onSecondary: Color(0xff381648),
      secondaryContainer: Color(0xffab82ba),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xffe9d4ff),
      onTertiary: Color(0xff31194e),
      tertiaryContainer: Color(0xffa085c2),
      onTertiaryContainer: Color(0xff000000),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff161217),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffe4d9e3),
      outline: Color(0xffb9afb9),
      outlineVariant: Color(0xff978d97),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe9e0e7),
      inversePrimary: Color(0xff5d3a6d),
      primaryFixed: Color(0xfff7d8ff),
      onPrimaryFixed: Color(0xff210032),
      primaryFixedDim: Color(0xffe3b7f3),
      onPrimaryFixedVariant: Color(0xff4a285a),
      secondaryFixed: Color(0xfff7d8ff),
      onSecondaryFixed: Color(0xff210032),
      secondaryFixedDim: Color(0xffe4b7f3),
      onSecondaryFixedVariant: Color(0xff4a285a),
      tertiaryFixed: Color(0xffeedcff),
      onTertiaryFixed: Color(0xff1b0239),
      tertiaryFixedDim: Color(0xffd7bafb),
      onTertiaryFixedVariant: Color(0xff422b60),
      surfaceDim: Color(0xff161217),
      surfaceBright: Color(0xff484349),
      surfaceContainerLowest: Color(0xff09060b),
      surfaceContainerLow: Color(0xff201c21),
      surfaceContainer: Color(0xff2b262c),
      surfaceContainerHigh: Color(0xff363137),
      surfaceContainerHighest: Color(0xff413c42),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xfffdeaff),
      surfaceTint: Color(0xffe3b7f3),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xffdfb3ef),
      onPrimaryContainer: Color(0xff180026),
      secondary: Color(0xfffdeaff),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xffdfb3ef),
      onSecondaryContainer: Color(0xff180026),
      tertiary: Color(0xfff8ecff),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xffd3b6f7),
      onTertiaryContainer: Color(0xff14002e),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff161217),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xfff8ecf7),
      outlineVariant: Color(0xffcabfca),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe9e0e7),
      inversePrimary: Color(0xff5d3a6d),
      primaryFixed: Color(0xfff7d8ff),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xffe3b7f3),
      onPrimaryFixedVariant: Color(0xff210032),
      secondaryFixed: Color(0xfff7d8ff),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xffe4b7f3),
      onSecondaryFixedVariant: Color(0xff210032),
      tertiaryFixed: Color(0xffeedcff),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xffd7bafb),
      onTertiaryFixedVariant: Color(0xff1b0239),
      surfaceDim: Color(0xff161217),
      surfaceBright: Color(0xff544e54),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff231e23),
      surfaceContainer: Color(0xff342f34),
      surfaceContainerHigh: Color(0xff3f3a40),
      surfaceContainerHighest: Color(0xff4b454b),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }


  ThemeData theme(ColorScheme colorScheme) => ThemeData(
     useMaterial3: true,
     brightness: colorScheme.brightness,
     colorScheme: colorScheme,
     textTheme: textTheme.apply(
       bodyColor: colorScheme.onSurface,
       displayColor: colorScheme.onSurface,
     ),
     scaffoldBackgroundColor: colorScheme.background,
     canvasColor: colorScheme.surface,
  );


  List<ExtendedColor> get extendedColors => [
  ];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
