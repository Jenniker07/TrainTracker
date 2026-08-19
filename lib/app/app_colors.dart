import 'package:flutter/material.dart';

/// Semantic colors from the TrainTracker design system that don't map
/// cleanly onto Material's [ColorScheme].
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.line,
    required this.line2,
    required this.text,
    required this.text2,
    required this.text3,
    required this.chip,
    required this.ok,
    required this.onFern,
  });

  final Color bg;
  final Color surface;
  final Color surface2;
  final Color line;
  final Color line2;
  final Color text;
  final Color text2;
  final Color text3;
  final Color chip;
  final Color ok;
  final Color onFern;

  static const light = AppColors(
    bg: Color(0xFFF7F6F4),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFF1F0EE),
    line: Color(0x1C000000),
    line2: Color(0x0F000000),
    text: Color(0xFF111111),
    text2: Color(0x8A000000),
    text3: Color(0x57000000),
    chip: Color(0x0D000000),
    ok: Color(0xFF127A46),
    onFern: Color(0xFFFFFFFF),
  );

  static const dark = AppColors(
    bg: Color(0xFF141A24),
    surface: Color(0xFF1B2331),
    surface2: Color(0xFF232D3E),
    line: Color(0x29BED4F5),
    line2: Color(0x17BED4F5),
    text: Color(0xFFF2F6FC),
    text2: Color(0xA3E0EAFA),
    text3: Color(0x6BE0EAFA),
    chip: Color(0x1ABED4F5),
    ok: Color(0xFF4CD183),
    onFern: Color(0xFF141A24),
  );

  @override
  AppColors copyWith({
    Color? bg,
    Color? surface,
    Color? surface2,
    Color? line,
    Color? line2,
    Color? text,
    Color? text2,
    Color? text3,
    Color? chip,
    Color? ok,
    Color? onFern,
  }) {
    return AppColors(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surface2: surface2 ?? this.surface2,
      line: line ?? this.line,
      line2: line2 ?? this.line2,
      text: text ?? this.text,
      text2: text2 ?? this.text2,
      text3: text3 ?? this.text3,
      chip: chip ?? this.chip,
      ok: ok ?? this.ok,
      onFern: onFern ?? this.onFern,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      line: Color.lerp(line, other.line, t)!,
      line2: Color.lerp(line2, other.line2, t)!,
      text: Color.lerp(text, other.text, t)!,
      text2: Color.lerp(text2, other.text2, t)!,
      text3: Color.lerp(text3, other.text3, t)!,
      chip: Color.lerp(chip, other.chip, t)!,
      ok: Color.lerp(ok, other.ok, t)!,
      onFern: Color.lerp(onFern, other.onFern, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
