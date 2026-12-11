## 1.4.0
Tema oscuro del maestro XD Dark (`PIDI-M3-Maestro-Dark.xd`, v14 · Dark, 10 dic 2026; propuesta de Diseño pendiente de validación).
- Superficies Dark: componentes sobre la página en `#22222C` (antes un tono más oscuro), contenedores `#1D1B1A`, `#221F1E`, `#2C2928`, `#373433` y `#3B3938`. Los contenedores bajos ya no son más claros que el fondo, como en el maestro.
- Contenido activo e indicadores en `#C2A787` (`bordeActivo` y `accionTexto`).
- Estados Dark: hover `#584327` y pulsado `#725A3D` sobre superficie; hover `#C2A787` y pulsado `#A78C6D` sobre primario; anillo de foco `#E5E2E0`.
- Deshabilitado Dark: `#E5E2E0` al 12 % (fondo) y al 38 % (contenido) sobre `#22222C`.
- `informativoBorde` Dark `#73A9D8` (Diseño) en lugar de `#81AAFF`; encabezado institucional `#181719` también en Dark.
- Nuevo origen `xd-dark` en `pidi-tokens.json` para los valores del maestro Dark.

## 1.3.1
Correcciones de contraste y paridad con Compose.
- Checkbox marcado: borde en `bordeActivo` (#8A7660). El beige sobre blanco daba 2.2:1 y el contorno de un control pide 3:1. El relleno sigue en beige.
- `alertaBorde` claro #C6A000 → #907400 (2.1:1 → 3.9:1 sobre `alertaFondo`) e `informativoBorde` oscuro #0062B8 → #81AAFF (2.4:1 → 6.4:1 sobre `informativoFondo`). Tonos derivados del mismo matiz: pendiente de Diseño.
- `PidiTextField`: nuevo parámetro `error`. Con `error: true` sin `errorText`, o cuando el `validator` devuelve una cadena vacía, muestra y anuncia `PidiTextos.errorPredeterminado` («Ingresa un valor válido»), igual que en Compose.
- Capturas de `docs/capturas` regeneradas con el aspecto de la 1.3 (antes eran las de la 1.1.1).
- Pruebas del checkbox, del contraste de los mensajes y del error predeterminado.

## 1.3.0
Alineado con el maestro XD PIDI Material 3 v14 (observaciones PIDI del 8 dic 2026).
- Anillo de foco a 3 px del contenedor visible (antes 2), con radio + 3 y 2 px en controles de radio 0.
- Selección en beige `primary` con hover #B1987B, presionado #9E876E y contenido `onPrimary` en segmentados, chips, navegación, listas y selector de periodo (antes `primaryContainer`).
- Progreso: pista `primaryContainer` (#EEE5DC); circular de 48 con trazo de 4.
- Selector de hora: manecilla en `bordeActivo`.
- Nuevas medidas de listas (56/72/88, densidades 48 y 40) y mensaje de error predeterminado «Ingresa un valor válido».
- Contenido sobre la selección beige en `onPrimary` y texto de acción en `accionTexto` en lugar de #8A7660, que no alcanza AA como texto (pendiente de Diseño).
- `PidiTextos.errorPredeterminado`, `PidiDimens.listItem*Height` y `circularProgressSize`.

## 1.2.0
Alineado con el maestro XD PIDI Material 3 v12 y las fichas del sistema de diseño.
- Tema claro con los 49 roles de la biblioteca XD (antes había roles derivados): `errorContainer` #E5B7B0, `secondaryContainer` #ECECED, contenedores de superficie #FFFFFF → #EBEBEB, `scrim` #121212, roles fixed PIDI.
- Nuevos colores PIDI en `PidiColors`: `bordeActivo`, `foco`, `accionHover`, `accionPresionada`, `estadoHover`, `estadoPresionado`, `beigeClaro`, `inactivoFondo`, `inactivoTexto`, `encabezadoApp`, `sobreEncabezadoApp` y la familia de mensajes (informativo, éxito, alerta, emergencia). Se quita `focusRing` (ahora `foco`). El éxito usa los colores PIDI (#BAECD1 y #199A56).
- Sin ondas (ripple). Hover y pulsado con colores explícitos en botones, chips, segmentados, menús, listas y pestañas.
- Foco de teclado con borde de 2 px `foco`. Nuevo `PidiFocusRing` para el anillo separado 2 px.
- Botón Outlined: fondo blanco, borde `primary` y texto `onSurface`. Elevated se ve como Outlined (no es PIDI).
- Radio seleccionado, pestaña activa, progreso, campo y buscador enfocados en `bordeActivo` (corrige el contraste 2.1:1 del radio).
- Checkbox, switch, chips (radio 6, 32 de alto), tarjetas (radio 8, borde, sin tinte), diálogos (radio 12, `surfaceContainerHigh`, velo 32 %), menús (`surfaceContainer`, 44), snackbar, tooltip, insignias, barra de app (64), navegación y selector de fecha (radio 6) según las fichas.
- Campos: caja blanca, borde hover `onSurface`, foco 2 px `bordeActivo`, deshabilitado `inactivoFondo`. `PidiTextField` usa `labelMedium` en la etiqueta y nuevo parámetro `obligatorio`.
- Tipografía: escala responsiva PIDI (display 52/48/40, headline 28/24/20, títulos y botones en Bold, tracking 0).
- Superficies sin tinte al elevarse.

## 1.1.1
- El menú desplegable (DropdownMenu) usa la misma caja de 40 y los mismos bordes que los campos de texto; antes medía 56.

## 1.1.0
- Tema oscuro calculado con las reglas de tono de Material 3 sobre las paletas PIDI (antes venía copiado fijo). Las superficies (tarjetas, menús, hojas) ahora van de más oscura a más clara a partir del fondo PIDI #22222C y con su mismo tono.
- PidiTextField: TalkBack y VoiceOver anuncian un solo elemento con la etiqueta como nombre del campo, y la etiqueta se pinta de rojo también cuando el error viene del validator de un Form. Nuevos parámetros focusNode y autofillHints.
- flutter_lints 6.0.0.
- Pruebas del tema oscuro, de los botones de acción, de la semántica y del error del campo.

## 1.0.0
- Primera versión: esquemas Light y Dark PIDI, escala tipográfica Roboto, formas de 4 px en controles, espaciado y PidiTextField.
