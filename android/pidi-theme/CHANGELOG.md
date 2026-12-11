## 1.4.0
Tema oscuro del maestro XD Dark (`PIDI-M3-Maestro-Dark.xd`, v14 · Dark, 10 dic 2026; propuesta de Diseño pendiente de validación).
- Superficies Dark: componentes sobre la página en `#22222C` (antes un tono más oscuro), contenedores `#1D1B1A`, `#221F1E`, `#2C2928`, `#373433` y `#3B3938`. Los contenedores bajos ya no son más claros que el fondo, como en el maestro.
- Contenido activo e indicadores en `#C2A787` (`bordeActivo` y `accionTexto`).
- Estados Dark: hover `#584327` y pulsado `#725A3D` sobre superficie; hover `#C2A787` y pulsado `#A78C6D` sobre primario; anillo de foco `#E5E2E0`.
- Deshabilitado Dark: `#E5E2E0` al 12 % (fondo) y al 38 % (contenido) sobre `#22222C`.
- `informativoBorde` Dark `#73A9D8` (Diseño) en lugar de `#81AAFF`; encabezado institucional `#181719` también en Dark.
- Nuevo origen `xd-dark` en `pidi-tokens.json` para los valores del maestro Dark.

## 1.3.1
Correcciones de contraste y de compilación.
- `compileSdk` 37.1: el Compose BOM 2026.12.00 (Material3 1.5.0, Compose 1.13.1) exige compilar contra Android 37.1; con 36 falla `checkReleaseAarMetadata`.
- `PidiDefaults.timePickerColors()`: nombres de parámetros de Material3 1.5.0 (`timeSelectorContainerColor`, `timeSelectorContentColor`, `periodSelectorContainerColor`); los anteriores con «Unselected» ya no existen y no compilaba.
- `PidiCheckbox` marcado: borde en `bordeActivo` (#8A7660). El beige sobre blanco daba 2.2:1 y el contorno de un control pide 3:1. El relleno sigue en beige.
- `alertaBorde` claro #C6A000 → #907400 (2.1:1 → 3.9:1 sobre `alertaFondo`) e `informativoBorde` oscuro #0062B8 → #81AAFF (2.4:1 → 6.4:1 sobre `informativoFondo`). Tonos derivados del mismo matiz: pendiente de Diseño.

## 1.3.0
Alineado con el maestro XD PIDI Material 3 v14 (observaciones PIDI del 8 dic 2026).
- Anillo de foco a 3 px del contenedor visible (antes 2), con radio + 3 y 2 px en controles de radio 0.
- Selección en beige `primary` con hover #B1987B, presionado #9E876E y contenido `onPrimary` en segmentados, chips, navegación, listas y selector de periodo (antes `primaryContainer`).
- Progreso: pista `primaryContainer` (#EEE5DC); circular de 48 con trazo de 4.
- Selector de hora: manecilla en `bordeActivo`.
- Nuevas medidas de listas (56/72/88, densidades 48 y 40) y mensaje de error predeterminado «Ingresa un valor válido».
- Contenido sobre la selección beige en `onPrimary` y texto de acción en `accionTexto` en lugar de #8A7660, que no alcanza AA como texto (pendiente de Diseño).
- Nuevo `PidiDefaults` con los colores PIDI para segmentados, chips, barra y riel de navegación, filas de lista seleccionadas y selector de hora.
- `PidiTextField` anuncia «Ingresa un valor válido» cuando hay error sin texto propio (`PidiTextos.ERROR_PREDETERMINADO`).

## 1.2.0
Alineado con el maestro XD PIDI Material 3 v12 y las fichas del sistema de diseño.
- Tema claro con los 49 roles de la biblioteca XD; nuevos colores PIDI en `PidiExtendedColors` (`bordeActivo`, `foco`, estados, inactivo, encabezado y mensajes). Se quita `focusRing` (ahora `foco`).
- Sin ondas (ripple): `PidiTheme` provee `LocalRippleConfiguration` nulo.
- `PidiFilledButton`, `PidiOutlinedButton` y `PidiTextButton` con hover, pulsado y deshabilitado PIDI y anillo de foco de 2 dp separado 2 dp (`Modifier.pidiFocusRing`). Outlined: fondo blanco, borde `primary`, texto `onSurface`.
- `PidiTonalButton` y `PidiElevatedButton` obsoletos (no son PIDI): se muestran como Outlined.
- Nuevos `PidiRadioButton` (seleccionado en `bordeActivo`), `PidiCheckbox` y `PidiSwitch`.
- `PidiTextField`: etiqueta en `labelMedium`, caja blanca, foco 2 dp `bordeActivo`, deshabilitado `inactivoFondo`, parámetro `required`.
- Escala de forma 4 · 6 · 8 · 12 y `PidiShapes.chip`, `card`, `modal`. Tipografía responsiva PIDI.

## 1.1.0
- Tema oscuro calculado con las reglas de tono de M3 sobre las paletas PIDI.
- `PidiTextField`: TalkBack anuncia un solo elemento con la etiqueta como nombre y el error.
- Android Gradle Plugin 9.

## 1.0.0
- Primera versión.
