// Generado desde tokens/pidi-tokens.json v1.4.0 con tools/generar_temas.py. No editar a mano.

/// Espaciado PIDI (base de 8 px lógicos).
abstract final class PidiSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double entreAcciones = 20;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Radios de esquina PIDI.
abstract final class PidiRadius {
  /// radius-100: botones, segmentados, buscador, campos, menús, snackbar y tooltip.
  static const double control = 4;
  /// radius-150: chips, combos y calendario.
  static const double chip = 6;
  /// radius-200: tarjetas.
  static const double tarjeta = 8;
  /// radius-300: diálogos y hojas.
  static const double modal = 12;
  static const double none = 0;
  static const double extraSmall = 4;
  static const double small = 6;
  static const double medium = 8;
  static const double large = 12;
  static const double extraLarge = 12;
}

/// Medidas de interacción y accesibilidad PIDI.
abstract final class PidiDimens {
  static const double minTouchTarget = 48;
  static const double controlHeight = 40;
  static const double textFieldHeight = 40;
  static const double focusWidth = 2;
  static const double focusOffset = 3;
  static const double chipHeight = 32;
  static const double searchBarHeight = 48;
  static const double menuItemHeight = 44;
  static const double listItemMinHeight = 56;
  static const double listItemTwoLineHeight = 72;
  static const double listItemThreeLineHeight = 88;
  static const double listItemDenseHeight = 48;
  static const double listItemCompactHeight = 40;
  static const double circularProgressSize = 48;
  static const double appBarHeight = 64;
  static const double tabIndicatorHeight = 4;
  static const double progressThickness = 4;
  static const double scrimOpacity = 0.32;
}

/// Textos predeterminados PIDI.
abstract final class PidiTextos {
  /// Mensaje de error cuando el campo no trae uno propio.
  static const String errorPredeterminado = 'Ingresa un valor válido';
}
