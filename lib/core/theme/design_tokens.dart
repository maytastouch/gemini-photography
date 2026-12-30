import 'package:jaspr/dom.dart';

/// Warm Editorial & Lifestyle design system tokens for Gemini Photography.
///
/// Updating colors or typography here automatically updates the entire
/// storefront and photographer CMS while preserving visual contrast.
abstract final class DesignTokens {
  // Warm editorial neutrals
  static const Color canvas = Color('#FAF7F2');
  static const Color surface = Color('#FFFFFF');
  static const Color surfaceWarm = Color('#F2ECE3');
  static const Color surfaceMuted = Color('#EAE2D6');
  static const Color border = Color('#E3DACD');
  static const Color borderStrong = Color('#CFC3B2');

  // Typography ink hierarchy
  static const Color inkPrimary = Color('#1F1B18');
  static const Color inkSecondary = Color('#5C534B');
  static const Color inkMuted = Color('#8A7F75');

  // Editorial terracotta accent
  static const Color accent = Color('#9A5B40');
  static const Color accentDark = Color('#7A452E');
  static const Color accentSoft = Color('#F4E8E1');

  // Dark editorial contrast (hero badges, CMS sidebar, primary buttons)
  static const Color obsidian = Color('#1B1815');
  static const Color obsidianSoft = Color('#2A2521');
  static const Color boneText = Color('#F6F1EA');

  // Semantic status palette
  static const Color success = Color('#2F644B');
  static const Color successSoft = Color('#E8F3EC');
  static const Color warning = Color('#9F631F');
  static const Color warningSoft = Color('#FCF2E3');
  static const Color danger = Color('#9C3B38');
  static const Color dangerSoft = Color('#FBEBE9');
  static const Color info = Color('#3D5A73');
  static const Color infoSoft = Color('#EAF0F5');

  // Font families
  static const FontFamily serifFont = FontFamily.list([
    FontFamily('Cormorant Garamond'),
    FontFamily('Georgia'),
    FontFamilies.serif,
  ]);

  static const FontFamily sansFont = FontFamily.list([
    FontFamily('Plus Jakarta Sans'),
    FontFamily('-apple-system'),
    FontFamily('BlinkMacSystemFont'),
    FontFamilies.sansSerif,
  ]);

  // Layout constraints
  static const Unit maxContentWidth = Unit.pixels(1200);
}
