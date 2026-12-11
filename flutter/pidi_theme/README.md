# pidi_theme (Flutter)

Tema PIDI Material 3 para apps Flutter 3.47 o posterior (pensado para la versión del equipo, 3.50).

Desde Flutter 3.47, Material vive en el paquete `material_ui` y `package:flutter/material.dart` está obsoleto. Este paquete ya usa `material_ui`; en la app importa también `package:material_ui/material_ui.dart`.

## Instalar

Mientras no exista un repositorio de paquetes interno, agrégalo desde Git o desde una ruta local en el `pubspec.yaml` de la app:

```yaml
dependencies:
  pidi_theme:
    git:
      url: https://github.com/forozco/pidi-m3-apps.git
      path: flutter/pidi_theme
      ref: v1.4.0
```

## Usar

```dart
import 'package:material_ui/material_ui.dart';
import 'package:pidi_theme/pidi_theme.dart';

MaterialApp(
  theme: PidiTheme.light,
  darkTheme: PidiTheme.dark,
  home: const MiPantalla(),
);
```

- Colores del tema: `Theme.of(context).colorScheme.primary`, etc.
- Colores PIDI sin rol en M3 (borde activo, foco, estados, inactivo, encabezado institucional, mensajes, roles fixed): `context.pidiColors.bordeActivo`, `context.pidiColors.successContainer`…
- Espaciado, radios y medidas: `PidiSpacing.md`, `PidiRadius.control`, `PidiDimens.minTouchTarget`.
- Campo con etiqueta arriba: `PidiTextField(label: 'Correo electrónico', obligatorio: true)`.
- Anillo de foco exacto (a 3 px del contenedor): `PidiFocusRing(child: …)`.
- Mensaje de error predeterminado: `PidiTextos.errorPredeterminado` («Ingresa un valor válido»).
- Todos los demás widgets de Material 3 (`FilledButton`, `OutlinedButton`, `TextButton`, `Checkbox`, `Radio`, `Switch`, `Card`, `AlertDialog`, `SegmentedButton`, `SearchBar`, `FilterChip`, `TabBar`, `MenuAnchor`…) ya salen con el estilo PIDI: sin ondas, con hover y pulsado PIDI y foco de teclado visible. Tonal y Elevated no son PIDI.

## Roboto en iOS

Android ya trae Roboto. Para que iOS y web también la usen, agrega los archivos de Roboto (licencia Apache 2.0) a la app:

```yaml
flutter:
  fonts:
    - family: Roboto
      fonts:
        - asset: assets/fonts/Roboto-Regular.ttf
          weight: 400
        - asset: assets/fonts/Roboto-Medium.ttf
          weight: 500
```

## Actualizar

No edites `lib/src/pidi_colors.dart`, `pidi_typography.dart` ni `pidi_tokens.dart`: se generan desde `tokens/pidi-tokens.json` con `python3 tools/generar_temas.py`.
