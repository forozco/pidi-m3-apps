# pidi-theme (Jetpack Compose)

Tema PIDI Material 3 para apps Android con Jetpack Compose y Material 3.

## Instalar

**Opción A · módulo en el proyecto:** copia la carpeta `pidi-theme` junto al módulo `app` y agrégalo en `settings.gradle.kts`:

```kotlin
include(":pidi-theme")
```

```kotlin
// app/build.gradle.kts
dependencies {
    implementation(project(":pidi-theme"))
}
```

**Opción B · repositorio Maven interno (recomendada para varias apps):** publica con `./gradlew :pidi-theme:publish` y en cada app:

```kotlin
implementation("mx.ine.pidi:pidi-theme:1.4.0")
```

El módulo está escrito para Android Gradle Plugin 9 (Kotlin integrado). En AGP 8, agrega `id("org.jetbrains.kotlin.android")` en `plugins`. Con el Compose BOM 2026.12.00, `compileSdk` debe ser 37.1 o mayor. Si el equipo usa otro BOM, ajusta en `build.gradle.kts` el BOM, `compileSdk` y `minSdk`.

## Usar

```kotlin
setContent {
    PidiTheme {
        MiApp()
    }
}
```

- Colores del tema: `MaterialTheme.colorScheme.primary`, etc.
- Colores PIDI extra (éxito, foco, texto de acción, roles fixed): `PidiTheme.colors.success`.
- Espaciado y medidas: `PidiSpacing.md`, `PidiDimens.minTouchTarget`, `PidiShapes.control`.
- Botones PIDI: `PidiFilledButton` (primario) y `PidiOutlinedButton` (secundario), y `PidiTextButton` para bajo énfasis. Traen hover, pulsado, deshabilitado y anillo de foco PIDI. Tonal y Elevated no son PIDI.
- Selección: `PidiCheckbox`, `PidiRadioButton` (seleccionado en `bordeActivo`) y `PidiSwitch`.
- Campo con etiqueta arriba: `PidiTextField(value, onValueChange, label = "Correo electrónico", required = true)`.
- Anillo de foco para otros controles: `Modifier.pidiFocusRing(visible, PidiTheme.colors.foco)`.
- Selección beige en componentes de Material 3: `PidiDefaults.segmentedButtonColors()`, `filterChipColors()`, `navigationBarItemColors()`, `navigationRailItemColors()`, `listItemSelectedColors()` y `timePickerColors()`.
- Mensaje de error predeterminado: `PidiTextos.ERROR_PREDETERMINADO` («Ingresa un valor válido»).
- El resto de componentes de Material 3 (`TopAppBar`, `OutlinedCard`, `AlertDialog`, `ListItem`…) toma colores, tipografía y formas del tema. Los que conservan la forma o el color de M3 necesitan un parámetro; están en `docs/mapa-componentes.md` (por ejemplo `SegmentedButton(shape = PidiShapes.control)`, `FilterChip(shape = PidiShapes.chip)` o el indicador de pestañas en `bordeActivo`).

PIDI no usa ondas (ripple): `PidiTheme` las desactiva.

El color dinámico de Android 12+ está desactivado: la app siempre muestra los colores PIDI.

## Actualizar

No edites `Color.kt`, `Type.kt`, `Shape.kt` ni `Spacing.kt`: se generan desde `tokens/pidi-tokens.json` con `python3 tools/generar_temas.py`. `Theme.kt` y `Components.kt` sí se editan a mano.
