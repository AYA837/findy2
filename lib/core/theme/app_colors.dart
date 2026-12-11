//to make the UI share the same colors , fonts , and styling 
//all the colors will be included here as a big class called App colors 
//same prinicple for app fonts and style
// ============================================================================
// app_colors.dart
// ----------------------------------------------------------------------------
// Single source of truth for every color used in the app.
// To re-theme the app, only edit this file.
//
// The private constructor prevents anyone from creating an instance:
// we only use the static constants (AppColors.background, ...).
// ============================================================================

import 'package:flutter/material.dart';
class AppColors {
  AppColors._();

  static bool isLight(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light;

  static Color backgroundFor(BuildContext context) =>
      isLight(context) ? lightBackground : background;
  static Color surfaceFor(BuildContext context) =>
      isLight(context) ? lightSurface : surface;
  static Color secondarySurfaceFor(BuildContext context) =>
      isLight(context) ? lightSecondarySurface : authCard;
  static Color borderFor(BuildContext context) =>
      isLight(context) ? lightBorder : surfaceBorder;
  static Color textPrimaryFor(BuildContext context) =>
      isLight(context) ? lightTextPrimary : textPrimary;
  static Color textSecondaryFor(BuildContext context) =>
      isLight(context) ? lightTextSecondary : textSecondary;
  static Color textMutedFor(BuildContext context) =>
      isLight(context) ? lightTextSecondary : textMuted;
  static Color primaryFor(BuildContext context) =>
      isLight(context) ? lightPrimaryPlum : primary;
  static Color accentFor(BuildContext context) =>
      isLight(context) ? lightPrimaryRed : primaryLight;
  static Color accentTextFor(BuildContext context) =>
      isLight(context) ? lightPrimaryPlum : accentText;
  static Color lostAccentFor(BuildContext context) =>
      isLight(context) ? lightPrimaryRed : lostAccent;
  static Color foundAccentFor(BuildContext context) =>
      isLight(context) ? lightPrimaryPlum : foundAccent;
  static Color dividerFor(BuildContext context) =>
      isLight(context) ? lightBorder : divider;
  static Color iconTileFor(BuildContext context) =>
      isLight(context) ? lightSecondarySurface : iconTile;
  static Color itemTileStartFor(BuildContext context) =>
      isLight(context) ? lightSecondarySurface : itemTileStart;
  static Color itemTileEndFor(BuildContext context) =>
      isLight(context) ? lightSecondarySurface : itemTileEnd;
  static Color itemIconFor(BuildContext context) =>
      isLight(context) ? lightPrimaryPlum : itemIcon;
  static Color countBadgeFor(BuildContext context) =>
      isLight(context) ? lightSecondarySurface : countBadge;
  static Color countBadgeTextFor(BuildContext context) =>
      isLight(context) ? lightPrimaryPlum : countBadgeText;
  static Color badgeOnSurfaceFor(BuildContext context) =>
      isLight(context) ? lightSecondarySurface : badgeOnSurface;
  static Color badgeTextFor(BuildContext context) =>
      isLight(context) ? lightTextPrimary : Colors.white;
  static Color actionOnBrandFor(BuildContext context) =>
      Theme.of(context).colorScheme.onPrimary;
  static Color buttonLightFor(BuildContext context) =>
      isLight(context) ? lightSecondarySurface : buttonLight;
  static Color buttonLightTextFor(BuildContext context) =>
      isLight(context) ? lightPrimaryPlum : buttonLightText;

  // ---- Soft Burgundy & Rose light theme -----------------------------------
  static const Color lightBackground = Color(0xFFF3E9EC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSecondarySurface = Color(0xFFE8D5DC);
  static const Color lightBorder = Color(0xFFD8BAC6);
  static const Color lightPrimaryPlum = Color(0xFF702D49);
  static const Color lightPrimaryRed = Color(0xFFB71C2E);
  static const Color lightTextPrimary = Color(0xFF351D29);
  static const Color lightTextSecondary = Color(0xFF806B75);

  // ---- Backgrounds ---------------------------------------------------------
  static const Color background = Color(0xFF16060A); // page background
  static const Color surface = Color(0xFF220A10); // cards, search bar, nav bar
  static const Color surfaceBorder = Color(0xFF4A1822); // thin card outlines
  static const Color iconTile = Color(0xFF3A1019); // square icon container
  static const Color divider = Color(0xFF3A141C); // lines between list rows

  // ---- Brand / accent ------------------------------------------------------
  static const Color primary = Color(0xFFC41E3A); // main red (FAB, avatar)
  static const Color primaryLight = Color(0xFFE0455B); // icons on dark tiles
  static const Color primaryGlow = Color(0x66C41E3A); // soft glow (40% alpha)
  static const Color accentText = Color(0xFFF07585); // "See all", section icons

  // ---- Lost / Found section accents ----------------------------------------
  static const Color lostAccent = Color(0xFFC41E3A); // strong red left strip
  static const Color foundAccent = Color(0xFFE8707F); // lighter coral left strip

  // ---- Highlighted ("live") card gradient ----------------------------------
  static const Color liveGradientStart = Color(0xFFC41E3A);
  static const Color liveGradientEnd = Color(0xFF6E0E1E);

  // ---- Text ----------------------------------------------------------------
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFD9B8BD); // subtitles, hints
  static const Color textMuted = Color(0xFF9C7A80); // inactive nav, placeholders

  // ---- Buttons -------------------------------------------------------------
  static const Color buttonLight = Color(0xFFFBE9EC); // "Open" button fill
  static const Color buttonLightText = Color(0xFF4A0A14); // "Open" text

  // ---- Badges / pills ------------------------------------------------------
  static const Color badgeOnGradient = Color(0x40000000); // "Live now" pill
  static const Color badgeOnSurface = Color(0xFF3A1019); // "Enterprise" pill
  static const Color countBadge = Color(0xFF4A1A24); // item counter circle
  static const Color countBadgeText = Color(0xFFF2B8BF); // item counter number
  static const Color livePillBackground = Color(0xFF4A1018); // "Live" pill
  static const Color liveDot = Color(0xFFFF6B7D); // dot inside the live pill

  // ---- Item icon tiles (gradient squares in the lost/found lists) ----------
  static const Color itemTileStart = Color(0xFF4A1620);
  static const Color itemTileEnd = Color(0xFF2E0E15);
  static const Color itemIcon = Color(0xFFE8606F);

  // Colors retained for existing auth, form, and profile surfaces.
  static const Color authBackground = Color(0xFF130407);
  static const Color authCard = Color(0xFF280C14);
  static const Color authInput = Color(0xFF21080F);
  static const Color authPrimary = Color(0xFFBB1835);
  static const Color authAccent = Color(0xFFF07891);
  static const Color authText = Color(0xFFFFFFFF);
  static const Color authSecondaryText = Color(0xFFC5AAB2);
  static const Color authBorder = Color(0xFF51202D);
}
