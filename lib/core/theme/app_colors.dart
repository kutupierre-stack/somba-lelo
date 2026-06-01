import 'package:flutter/material.dart';

/// Identité visuelle **Somba Lelo Mobile** — distincte du site React
/// (`somba-lelo-marketplace` rouge #dc2626 + jaune #eab308).
///
/// Direction : marché congolais — confiance (vert), action (terre cuite),
/// clarté (fond chaud), eau/info (bleu rivière). Voir `docs/DESIGN.md`.
abstract final class AppColors {
  // —— Primaire : confiance, croissance, ancrage local ——
  static const Color primary50 = Color(0xFFECFDF5);
  static const Color primary100 = Color(0xFFD1FAE5);
  static const Color primary600 = Color(0xFF047857);
  static const Color primary700 = Color(0xFF065F46);
  static const Color primary800 = Color(0xFF064E3B);

  // —— Accent : promos, « Acheter », chaleur (≠ jaune du site web) ——
  static const Color accent50 = Color(0xFFFFF7ED);
  static const Color accent100 = Color(0xFFFFEDD5);
  static const Color accent500 = Color(0xFFEA580C);
  static const Color accent600 = Color(0xFFC2410C);

  // —— Bleu rivière : liens, livraison, informations ——
  static const Color river = Color(0xFF0369A1);
  static const Color riverLight = Color(0xFFE0F2FE);

  // Alias utilisés dans l’app
  static const Color primary = primary600;
  static const Color primaryDark = primary700;
  static const Color primaryLight = primary100;

  static const Color accent = accent500;
  static const Color accentDark = accent600;

  // —— Surfaces & texte (neutres chauds, pas gris froid) ——
  static const Color background = Color(0xFFFAF8F5);
  static const Color pageBg = background;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1C1917);
  static const Color textSecondary = Color(0xFF57534E);
  static const Color textMuted = Color(0xFF78716C);
  static const Color border = Color(0xFFE7E0D6);

  static const Color footerBg = Color(0xFF1C2B28);

  static const Color success = Color(0xFF15803D);
  static const Color error = Color(0xFFB91C1C);
  static const Color warning = Color(0xFFD97706);

  /// Dégradé d’accueil (hero, auth).
  static const List<Color> heroGradient = [
    primary50,
    background,
    accent50,
  ];

  /// Dégradé illustration / cartes promo.
  static const List<Color> brandGradient = [
    primary600,
    Color(0xFF0D9488),
    accent500,
  ];
}
