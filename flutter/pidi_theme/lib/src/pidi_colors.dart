// Generado desde tokens/pidi-tokens.json v1.4.0 con tools/generar_temas.py. No editar a mano.
import 'package:material_ui/material_ui.dart';

const ColorScheme pidiLightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFFC5A989),
  onPrimary: Color(0xFF262626),
  primaryContainer: Color(0xFFEEE5DC),
  onPrimaryContainer: Color(0xFF453B30),
  secondary: Color(0xFF454247),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFECECED),
  onSecondaryContainer: Color(0xFF181719),
  tertiary: Color(0xFFDDD4CE),
  onTertiary: Color(0xFF262626),
  tertiaryContainer: Color(0xFFFCFBFA),
  onTertiaryContainer: Color(0xFF4D4A48),
  error: Color(0xFFAA1700),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFE5B7B0),
  onErrorContainer: Color(0xFF262626),
  surface: Color(0xFFFAFAFA),
  onSurface: Color(0xFF262626),
  onSurfaceVariant: Color(0xFF575453),
  outline: Color(0xFF4E5357),
  outlineVariant: Color(0xFFC5C9CC),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF121212),
  inverseSurface: Color(0xFF121212),
  onInverseSurface: Color(0xFFFFFFFF),
  inversePrimary: Color(0xFFC5A989),
  surfaceTint: Color(0xFFFAFAFA),
  surfaceDim: Color(0xFFE0E0E0),
  surfaceBright: Color(0xFFFFFFFF),
  surfaceContainerLowest: Color(0xFFFFFFFF),
  surfaceContainerLow: Color(0xFFF9FAFA),
  surfaceContainer: Color(0xFFF2F3F4),
  surfaceContainerHigh: Color(0xFFECECED),
  surfaceContainerHighest: Color(0xFFEBEBEB),
  primaryFixed: Color(0xFFEEE5DC),
  onPrimaryFixed: Color(0xFF453B30),
  primaryFixedDim: Color(0xFFC5A989),
  onPrimaryFixedVariant: Color(0xFF594C3E),
  secondaryFixed: Color(0xFFECECED),
  onSecondaryFixed: Color(0xFF181719),
  secondaryFixedDim: Color(0xFFC7C6C8),
  onSecondaryFixedVariant: Color(0xFF302E32),
  tertiaryFixed: Color(0xFFF5F2F0),
  onTertiaryFixed: Color(0xFF4D4A48),
  tertiaryFixedDim: Color(0xFFDDD4CE),
  onTertiaryFixedVariant: Color(0xFF635F5D),
);

const ColorScheme pidiDarkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFFDFC2A1),
  onPrimary: Color(0xFF402D12),
  primaryContainer: Color(0xFF584327),
  onPrimaryContainer: Color(0xFFFCDEBC),
  secondary: Color(0xFFC9C5CB),
  onSecondary: Color(0xFF322F34),
  secondaryContainer: Color(0xFF49464B),
  onSecondaryContainer: Color(0xFFE5E1E7),
  tertiary: Color(0xFFCEC5BF),
  onTertiary: Color(0xFF362F2A),
  tertiaryContainer: Color(0xFF4D4540),
  onTertiaryContainer: Color(0xFFEAE1DB),
  error: Color(0xFFFFB59F),
  onError: Color(0xFF601300),
  errorContainer: Color(0xFF8E1400),
  onErrorContainer: Color(0xFFFFDBD0),
  surface: Color(0xFF22222C),
  onSurface: Color(0xFFE5E2E0),
  onSurfaceVariant: Color(0xFFBFC8CF),
  outline: Color(0xFF8A9299),
  outlineVariant: Color(0xFF40484E),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFFE5E2E0),
  onInverseSurface: Color(0xFF32302F),
  inversePrimary: Color(0xFF725A3D),
  surfaceTint: Color(0xFF22222C),
  surfaceDim: Color(0xFF22222C),
  surfaceBright: Color(0xFF3B3938),
  surfaceContainerLowest: Color(0xFF22222C),
  surfaceContainerLow: Color(0xFF1D1B1A),
  surfaceContainer: Color(0xFF221F1E),
  surfaceContainerHigh: Color(0xFF2C2928),
  surfaceContainerHighest: Color(0xFF373433),
  primaryFixed: Color(0xFFEEE5DC),
  onPrimaryFixed: Color(0xFF453B30),
  primaryFixedDim: Color(0xFFC5A989),
  onPrimaryFixedVariant: Color(0xFF594C3E),
  secondaryFixed: Color(0xFFECECED),
  onSecondaryFixed: Color(0xFF181719),
  secondaryFixedDim: Color(0xFFC7C6C8),
  onSecondaryFixedVariant: Color(0xFF302E32),
  tertiaryFixed: Color(0xFFF5F2F0),
  onTertiaryFixed: Color(0xFF4D4A48),
  tertiaryFixedDim: Color(0xFFDDD4CE),
  onTertiaryFixedVariant: Color(0xFF635F5D),
);

/// Colores PIDI que no forman parte de [ColorScheme].
/// Se leen con `Theme.of(context).extension<PidiColors>()!` o `context.pidiColors`.
@immutable
class PidiColors extends ThemeExtension<PidiColors> {
  const PidiColors({
    required this.bordeActivo,
    required this.foco,
    required this.accionHover,
    required this.accionPresionada,
    required this.estadoHover,
    required this.estadoPresionado,
    required this.beigeClaro,
    required this.inactivoFondo,
    required this.inactivoTexto,
    required this.accionTexto,
    required this.encabezadoApp,
    required this.sobreEncabezadoApp,
    required this.informativoFondo,
    required this.informativoBorde,
    required this.informativoTexto,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.alertaFondo,
    required this.alertaBorde,
    required this.emergenciaFondo,
    required this.sobreEmergencia,
  });

  /// pidi-borde-activo: indicadores, iconos y trazos finos que M3 pinta en primary (radio, pestaña activa, progreso, campo enfocado, manecilla del reloj). El beige queda para rellenos.
  final Color bordeActivo;
  /// pidi-foco: anillo de foco de teclado de 2 dp, a 3 dp del contenedor visible.
  final Color foco;
  /// pidi-accion-hover: hover de la acción principal (botón Filled).
  final Color accionHover;
  /// pidi-accion-presionada: pulsado de la acción principal (botón Filled).
  final Color accionPresionada;
  /// Hover sobre superficie: botón Text, elementos clicables.
  final Color estadoHover;
  /// pidi-estado-presionado: pulsado sobre superficie.
  final Color estadoPresionado;
  /// pidi-beige-claro: fondo del botón Outlined en hover.
  final Color beigeClaro;
  /// pidi-inactivo-fondo: fondo de controles deshabilitados.
  final Color inactivoFondo;
  /// pidi-inactivo-texto: texto e iconos deshabilitados.
  final Color inactivoTexto;
  /// Texto de botón Text y enlaces (el beige primary no es para texto).
  final Color accionTexto;
  /// pidi-encabezado-app: encabezado institucional.
  final Color encabezadoApp;
  /// pidi-sobre-encabezado: texto e iconos sobre el encabezado institucional.
  final Color sobreEncabezadoApp;
  /// Mensaje informativo: fondo.
  final Color informativoFondo;
  /// Mensaje informativo: borde e icono.
  final Color informativoBorde;
  /// Mensaje informativo: texto.
  final Color informativoTexto;
  /// Mensaje de éxito: borde e icono.
  final Color success;
  /// Texto o icono sobre success (solo texto grande o iconos: contraste 3.5:1).
  final Color onSuccess;
  /// Mensaje de éxito: fondo.
  final Color successContainer;
  /// Texto sobre successContainer.
  final Color onSuccessContainer;
  /// Mensaje de alerta: fondo (texto en onSurface).
  final Color alertaFondo;
  /// Mensaje de alerta: borde e icono.
  final Color alertaBorde;
  /// Mensaje de emergencia: fondo.
  final Color emergenciaFondo;
  /// Texto e iconos sobre emergenciaFondo.
  final Color sobreEmergencia;

  static const PidiColors light = PidiColors(
    bordeActivo: Color(0xFF8A7660),
    foco: Color(0xFF4D4A48),
    accionHover: Color(0xFFB1987B),
    accionPresionada: Color(0xFF9E876E),
    estadoHover: Color(0xFFEEE5DC),
    estadoPresionado: Color(0xFFDCCBB8),
    beigeClaro: Color(0xFFF9F6F3),
    inactivoFondo: Color(0xFFEBEBEB),
    inactivoTexto: Color(0xFF575453),
    accionTexto: Color(0xFF453B30),
    encabezadoApp: Color(0xFF181719),
    sobreEncabezadoApp: Color(0xFFFFFFFF),
    informativoFondo: Color(0xFFD2E7FF),
    informativoBorde: Color(0xFF0062B8),
    informativoTexto: Color(0xFF004A8A),
    success: Color(0xFF199A56),
    onSuccess: Color(0xFFFFFFFF),
    successContainer: Color(0xFFBAECD1),
    onSuccessContainer: Color(0xFF262626),
    alertaFondo: Color(0xFFFDEEB0),
    alertaBorde: Color(0xFF907400),
    emergenciaFondo: Color(0xFF881200),
    sobreEmergencia: Color(0xFFFFFFFF),
  );

  static const PidiColors dark = PidiColors(
    bordeActivo: Color(0xFFC2A787),
    foco: Color(0xFFE5E2E0),
    accionHover: Color(0xFFC2A787),
    accionPresionada: Color(0xFFA78C6D),
    estadoHover: Color(0xFF584327),
    estadoPresionado: Color(0xFF725A3D),
    beigeClaro: Color(0xFF584327),
    inactivoFondo: Color(0xFF393942),
    inactivoTexto: Color(0xFF6C6B70),
    accionTexto: Color(0xFFC2A787),
    encabezadoApp: Color(0xFF181719),
    sobreEncabezadoApp: Color(0xFFFFFFFF),
    informativoFondo: Color(0xFF0B2A47),
    informativoBorde: Color(0xFF73A9D8),
    informativoTexto: Color(0xFFD2E7FF),
    success: Color(0xFF6ADD93),
    onSuccess: Color(0xFF00391B),
    successContainer: Color(0xFF103A24),
    onSuccessContainer: Color(0xFFE5E2E0),
    alertaFondo: Color(0xFF3D3410),
    alertaBorde: Color(0xFFC6A000),
    emergenciaFondo: Color(0xFF881200),
    sobreEmergencia: Color(0xFFFFFFFF),
  );

  @override
  PidiColors copyWith({Color? bordeActivo, Color? foco, Color? accionHover, Color? accionPresionada, Color? estadoHover, Color? estadoPresionado, Color? beigeClaro, Color? inactivoFondo, Color? inactivoTexto, Color? accionTexto, Color? encabezadoApp, Color? sobreEncabezadoApp, Color? informativoFondo, Color? informativoBorde, Color? informativoTexto, Color? success, Color? onSuccess, Color? successContainer, Color? onSuccessContainer, Color? alertaFondo, Color? alertaBorde, Color? emergenciaFondo, Color? sobreEmergencia}) {
    return PidiColors(
      bordeActivo: bordeActivo ?? this.bordeActivo,
      foco: foco ?? this.foco,
      accionHover: accionHover ?? this.accionHover,
      accionPresionada: accionPresionada ?? this.accionPresionada,
      estadoHover: estadoHover ?? this.estadoHover,
      estadoPresionado: estadoPresionado ?? this.estadoPresionado,
      beigeClaro: beigeClaro ?? this.beigeClaro,
      inactivoFondo: inactivoFondo ?? this.inactivoFondo,
      inactivoTexto: inactivoTexto ?? this.inactivoTexto,
      accionTexto: accionTexto ?? this.accionTexto,
      encabezadoApp: encabezadoApp ?? this.encabezadoApp,
      sobreEncabezadoApp: sobreEncabezadoApp ?? this.sobreEncabezadoApp,
      informativoFondo: informativoFondo ?? this.informativoFondo,
      informativoBorde: informativoBorde ?? this.informativoBorde,
      informativoTexto: informativoTexto ?? this.informativoTexto,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      alertaFondo: alertaFondo ?? this.alertaFondo,
      alertaBorde: alertaBorde ?? this.alertaBorde,
      emergenciaFondo: emergenciaFondo ?? this.emergenciaFondo,
      sobreEmergencia: sobreEmergencia ?? this.sobreEmergencia,
    );
  }

  @override
  PidiColors lerp(covariant ThemeExtension<PidiColors>? other, double t) {
    if (other is! PidiColors) return this;
    return PidiColors(
      bordeActivo: Color.lerp(bordeActivo, other.bordeActivo, t)!,
      foco: Color.lerp(foco, other.foco, t)!,
      accionHover: Color.lerp(accionHover, other.accionHover, t)!,
      accionPresionada: Color.lerp(accionPresionada, other.accionPresionada, t)!,
      estadoHover: Color.lerp(estadoHover, other.estadoHover, t)!,
      estadoPresionado: Color.lerp(estadoPresionado, other.estadoPresionado, t)!,
      beigeClaro: Color.lerp(beigeClaro, other.beigeClaro, t)!,
      inactivoFondo: Color.lerp(inactivoFondo, other.inactivoFondo, t)!,
      inactivoTexto: Color.lerp(inactivoTexto, other.inactivoTexto, t)!,
      accionTexto: Color.lerp(accionTexto, other.accionTexto, t)!,
      encabezadoApp: Color.lerp(encabezadoApp, other.encabezadoApp, t)!,
      sobreEncabezadoApp: Color.lerp(sobreEncabezadoApp, other.sobreEncabezadoApp, t)!,
      informativoFondo: Color.lerp(informativoFondo, other.informativoFondo, t)!,
      informativoBorde: Color.lerp(informativoBorde, other.informativoBorde, t)!,
      informativoTexto: Color.lerp(informativoTexto, other.informativoTexto, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(successContainer, other.successContainer, t)!,
      onSuccessContainer: Color.lerp(onSuccessContainer, other.onSuccessContainer, t)!,
      alertaFondo: Color.lerp(alertaFondo, other.alertaFondo, t)!,
      alertaBorde: Color.lerp(alertaBorde, other.alertaBorde, t)!,
      emergenciaFondo: Color.lerp(emergenciaFondo, other.emergenciaFondo, t)!,
      sobreEmergencia: Color.lerp(sobreEmergencia, other.sobreEmergencia, t)!,
    );
  }
}

extension PidiColorsContext on BuildContext {
  /// Atajo para `Theme.of(context).extension<PidiColors>()!`.
  PidiColors get pidiColors => Theme.of(this).extension<PidiColors>()!;
}
