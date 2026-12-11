// Generado desde tokens/pidi-tokens.json v1.4.0 con tools/generar_temas.py. No editar a mano.
package mx.ine.pidi.theme

import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color

internal val PidiLightColorScheme = lightColorScheme(
    primary = Color(0xFFC5A989),
    onPrimary = Color(0xFF262626),
    primaryContainer = Color(0xFFEEE5DC),
    onPrimaryContainer = Color(0xFF453B30),
    inversePrimary = Color(0xFFC5A989),
    secondary = Color(0xFF454247),
    onSecondary = Color(0xFFFFFFFF),
    secondaryContainer = Color(0xFFECECED),
    onSecondaryContainer = Color(0xFF181719),
    tertiary = Color(0xFFDDD4CE),
    onTertiary = Color(0xFF262626),
    tertiaryContainer = Color(0xFFFCFBFA),
    onTertiaryContainer = Color(0xFF4D4A48),
    background = Color(0xFFFAFAFA),
    onBackground = Color(0xFF262626),
    surface = Color(0xFFFAFAFA),
    onSurface = Color(0xFF262626),
    surfaceVariant = Color(0xFFEBEBEB),
    onSurfaceVariant = Color(0xFF575453),
    surfaceTint = Color(0xFFFAFAFA),
    inverseSurface = Color(0xFF121212),
    inverseOnSurface = Color(0xFFFFFFFF),
    error = Color(0xFFAA1700),
    onError = Color(0xFFFFFFFF),
    errorContainer = Color(0xFFE5B7B0),
    onErrorContainer = Color(0xFF262626),
    outline = Color(0xFF4E5357),
    outlineVariant = Color(0xFFC5C9CC),
    scrim = Color(0xFF121212),
    surfaceBright = Color(0xFFFFFFFF),
    surfaceContainer = Color(0xFFF2F3F4),
    surfaceContainerHigh = Color(0xFFECECED),
    surfaceContainerHighest = Color(0xFFEBEBEB),
    surfaceContainerLow = Color(0xFFF9FAFA),
    surfaceContainerLowest = Color(0xFFFFFFFF),
    surfaceDim = Color(0xFFE0E0E0),
)

internal val PidiDarkColorScheme = darkColorScheme(
    primary = Color(0xFFDFC2A1),
    onPrimary = Color(0xFF402D12),
    primaryContainer = Color(0xFF584327),
    onPrimaryContainer = Color(0xFFFCDEBC),
    inversePrimary = Color(0xFF725A3D),
    secondary = Color(0xFFC9C5CB),
    onSecondary = Color(0xFF322F34),
    secondaryContainer = Color(0xFF49464B),
    onSecondaryContainer = Color(0xFFE5E1E7),
    tertiary = Color(0xFFCEC5BF),
    onTertiary = Color(0xFF362F2A),
    tertiaryContainer = Color(0xFF4D4540),
    onTertiaryContainer = Color(0xFFEAE1DB),
    background = Color(0xFF22222C),
    onBackground = Color(0xFFE5E2E0),
    surface = Color(0xFF22222C),
    onSurface = Color(0xFFE5E2E0),
    surfaceVariant = Color(0xFF40484E),
    onSurfaceVariant = Color(0xFFBFC8CF),
    surfaceTint = Color(0xFF22222C),
    inverseSurface = Color(0xFFE5E2E0),
    inverseOnSurface = Color(0xFF32302F),
    error = Color(0xFFFFB59F),
    onError = Color(0xFF601300),
    errorContainer = Color(0xFF8E1400),
    onErrorContainer = Color(0xFFFFDBD0),
    outline = Color(0xFF8A9299),
    outlineVariant = Color(0xFF40484E),
    scrim = Color(0xFF000000),
    surfaceBright = Color(0xFF3B3938),
    surfaceContainer = Color(0xFF221F1E),
    surfaceContainerHigh = Color(0xFF2C2928),
    surfaceContainerHighest = Color(0xFF373433),
    surfaceContainerLow = Color(0xFF1D1B1A),
    surfaceContainerLowest = Color(0xFF22222C),
    surfaceDim = Color(0xFF22222C),
)

/**
 * Colores PIDI que no forman parte de ColorScheme: estado de éxito, anillo de foco,
 * color de texto de acción y roles «fixed» de Material 3.
 * Se leen con `PidiTheme.colors`.
 */
@Immutable
data class PidiExtendedColors(
    /** pidi-borde-activo: indicadores, iconos y trazos finos que M3 pinta en primary (radio, pestaña activa, progreso, campo enfocado, manecilla del reloj). El beige queda para rellenos. */
    val bordeActivo: Color,
    /** pidi-foco: anillo de foco de teclado de 2 dp, a 3 dp del contenedor visible. */
    val foco: Color,
    /** pidi-accion-hover: hover de la acción principal (botón Filled). */
    val accionHover: Color,
    /** pidi-accion-presionada: pulsado de la acción principal (botón Filled). */
    val accionPresionada: Color,
    /** Hover sobre superficie: botón Text, elementos clicables. */
    val estadoHover: Color,
    /** pidi-estado-presionado: pulsado sobre superficie. */
    val estadoPresionado: Color,
    /** pidi-beige-claro: fondo del botón Outlined en hover. */
    val beigeClaro: Color,
    /** pidi-inactivo-fondo: fondo de controles deshabilitados. */
    val inactivoFondo: Color,
    /** pidi-inactivo-texto: texto e iconos deshabilitados. */
    val inactivoTexto: Color,
    /** Texto de botón Text y enlaces (el beige primary no es para texto). */
    val accionTexto: Color,
    /** pidi-encabezado-app: encabezado institucional. */
    val encabezadoApp: Color,
    /** pidi-sobre-encabezado: texto e iconos sobre el encabezado institucional. */
    val sobreEncabezadoApp: Color,
    /** Mensaje informativo: fondo. */
    val informativoFondo: Color,
    /** Mensaje informativo: borde e icono. */
    val informativoBorde: Color,
    /** Mensaje informativo: texto. */
    val informativoTexto: Color,
    /** Mensaje de éxito: borde e icono. */
    val success: Color,
    /** Texto o icono sobre success (solo texto grande o iconos: contraste 3.5:1). */
    val onSuccess: Color,
    /** Mensaje de éxito: fondo. */
    val successContainer: Color,
    /** Texto sobre successContainer. */
    val onSuccessContainer: Color,
    /** Mensaje de alerta: fondo (texto en onSurface). */
    val alertaFondo: Color,
    /** Mensaje de alerta: borde e icono. */
    val alertaBorde: Color,
    /** Mensaje de emergencia: fondo. */
    val emergenciaFondo: Color,
    /** Texto e iconos sobre emergenciaFondo. */
    val sobreEmergencia: Color,
    val primaryFixed: Color,
    val onPrimaryFixed: Color,
    val primaryFixedDim: Color,
    val onPrimaryFixedVariant: Color,
    val secondaryFixed: Color,
    val onSecondaryFixed: Color,
    val secondaryFixedDim: Color,
    val onSecondaryFixedVariant: Color,
    val tertiaryFixed: Color,
    val onTertiaryFixed: Color,
    val tertiaryFixedDim: Color,
    val onTertiaryFixedVariant: Color,
)

internal val PidiLightExtendedColors = PidiExtendedColors(
    bordeActivo = Color(0xFF8A7660),
    foco = Color(0xFF4D4A48),
    accionHover = Color(0xFFB1987B),
    accionPresionada = Color(0xFF9E876E),
    estadoHover = Color(0xFFEEE5DC),
    estadoPresionado = Color(0xFFDCCBB8),
    beigeClaro = Color(0xFFF9F6F3),
    inactivoFondo = Color(0xFFEBEBEB),
    inactivoTexto = Color(0xFF575453),
    accionTexto = Color(0xFF453B30),
    encabezadoApp = Color(0xFF181719),
    sobreEncabezadoApp = Color(0xFFFFFFFF),
    informativoFondo = Color(0xFFD2E7FF),
    informativoBorde = Color(0xFF0062B8),
    informativoTexto = Color(0xFF004A8A),
    success = Color(0xFF199A56),
    onSuccess = Color(0xFFFFFFFF),
    successContainer = Color(0xFFBAECD1),
    onSuccessContainer = Color(0xFF262626),
    alertaFondo = Color(0xFFFDEEB0),
    alertaBorde = Color(0xFF907400),
    emergenciaFondo = Color(0xFF881200),
    sobreEmergencia = Color(0xFFFFFFFF),
    primaryFixed = Color(0xFFEEE5DC),
    onPrimaryFixed = Color(0xFF453B30),
    primaryFixedDim = Color(0xFFC5A989),
    onPrimaryFixedVariant = Color(0xFF594C3E),
    secondaryFixed = Color(0xFFECECED),
    onSecondaryFixed = Color(0xFF181719),
    secondaryFixedDim = Color(0xFFC7C6C8),
    onSecondaryFixedVariant = Color(0xFF302E32),
    tertiaryFixed = Color(0xFFF5F2F0),
    onTertiaryFixed = Color(0xFF4D4A48),
    tertiaryFixedDim = Color(0xFFDDD4CE),
    onTertiaryFixedVariant = Color(0xFF635F5D),
)

internal val PidiDarkExtendedColors = PidiExtendedColors(
    bordeActivo = Color(0xFFC2A787),
    foco = Color(0xFFE5E2E0),
    accionHover = Color(0xFFC2A787),
    accionPresionada = Color(0xFFA78C6D),
    estadoHover = Color(0xFF584327),
    estadoPresionado = Color(0xFF725A3D),
    beigeClaro = Color(0xFF584327),
    inactivoFondo = Color(0xFF393942),
    inactivoTexto = Color(0xFF6C6B70),
    accionTexto = Color(0xFFC2A787),
    encabezadoApp = Color(0xFF181719),
    sobreEncabezadoApp = Color(0xFFFFFFFF),
    informativoFondo = Color(0xFF0B2A47),
    informativoBorde = Color(0xFF73A9D8),
    informativoTexto = Color(0xFFD2E7FF),
    success = Color(0xFF6ADD93),
    onSuccess = Color(0xFF00391B),
    successContainer = Color(0xFF103A24),
    onSuccessContainer = Color(0xFFE5E2E0),
    alertaFondo = Color(0xFF3D3410),
    alertaBorde = Color(0xFFC6A000),
    emergenciaFondo = Color(0xFF881200),
    sobreEmergencia = Color(0xFFFFFFFF),
    primaryFixed = Color(0xFFEEE5DC),
    onPrimaryFixed = Color(0xFF453B30),
    primaryFixedDim = Color(0xFFC5A989),
    onPrimaryFixedVariant = Color(0xFF594C3E),
    secondaryFixed = Color(0xFFECECED),
    onSecondaryFixed = Color(0xFF181719),
    secondaryFixedDim = Color(0xFFC7C6C8),
    onSecondaryFixedVariant = Color(0xFF302E32),
    tertiaryFixed = Color(0xFFF5F2F0),
    onTertiaryFixed = Color(0xFF4D4A48),
    tertiaryFixedDim = Color(0xFFDDD4CE),
    onTertiaryFixedVariant = Color(0xFF635F5D),
)

internal val LocalPidiExtendedColors = staticCompositionLocalOf { PidiLightExtendedColors }
