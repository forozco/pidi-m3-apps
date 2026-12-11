# PIDI Material 3 para apps

El sistema de diseño **PIDI Material 3**, el de la biblioteca XD, convertido en código para las apps del INE en **Flutter** (Android y iOS) y **Jetpack Compose** (Android).

La idea es sencilla: lo que UX define en el XD (colores, tipografía, esquinas, estados de los botones) se escribe una sola vez aquí, y todas las apps lo heredan. Si mañana cambia un color, se cambia en este repo y todas las apps lo reciben al actualizarse.

**Versión actual: 1.3.1**, basada en el maestro XD PIDI Material 3 v14.

---

## Así se ven las pantallas

Estas pantallas de ejemplo están hechas solo con los componentes del paquete, sin estilos a mano.

| Inicio de sesión | Listado | Formulario con error | Ajustes |
|---|---|---|---|
| ![Inicio de sesión](docs/capturas/claro/01-inicio-sesion.png) | ![Listado](docs/capturas/claro/03-listado.png) | ![Formulario con error](docs/capturas/claro/07-formulario-con-error.png) | ![Ajustes](docs/capturas/claro/09-ajustes.png) |
| ![Inicio de sesión en modo oscuro](docs/capturas/oscuro/01-inicio-sesion.png) | ![Listado en modo oscuro](docs/capturas/oscuro/03-listado.png) | ![Formulario con error en modo oscuro](docs/capturas/oscuro/07-formulario-con-error.png) | ![Ajustes en modo oscuro](docs/capturas/oscuro/09-ajustes.png) |

Las 9 pantallas completas, en claro y en oscuro, están en [`docs/capturas`](docs/capturas): inicio de sesión, inicio, listado, estado vacío, detalle, formulario, formulario con error, confirmar eliminación y ajustes.

**Flujo de captura de actas** (marca provisional «ID app»): bienvenida, inicio de sesión, código QR, verificar datos, instrucciones de la fotografía y captura de datos, en claro y en oscuro, en [`docs/capturas/captura-actas`](docs/capturas/captura-actas). El código está en `flutter/ejemplo_pantallas/lib/captura_actas.dart`.

| Bienvenida | Código QR | Verificar datos | Captura de datos |
|---|---|---|---|
| ![Bienvenida](docs/capturas/captura-actas/claro/01-bienvenida.png) | ![Código QR](docs/capturas/captura-actas/claro/03-codigo-qr.png) | ![Verificar datos](docs/capturas/captura-actas/claro/04-verificar-datos.png) | ![Captura de datos](docs/capturas/captura-actas/claro/06-captura-datos.png) |
| ![Bienvenida en modo oscuro](docs/capturas/captura-actas/oscuro/01-bienvenida.png) | ![Código QR en modo oscuro](docs/capturas/captura-actas/oscuro/03-codigo-qr.png) | ![Verificar datos en modo oscuro](docs/capturas/captura-actas/oscuro/04-verificar-datos.png) | ![Captura de datos en modo oscuro](docs/capturas/captura-actas/oscuro/06-captura-datos.png) |

---

## Las reglas de diseño que ya vienen aplicadas

Quien haga una app no tiene que acordarse de nada de esto: el paquete lo aplica solo.

| Regla | Cómo se ve en la app |
|---|---|
| **El beige es para rellenos, no para texto** | Lo seleccionado (chips, segmentados, pestaña de la barra inferior) se rellena de beige `#C5A989` con el contenido en gris oscuro. Al pasar el cursor se oscurece a `#B1987B` y al presionar a `#9E876E`. |
| **Los detalles finos van en café** | El radio seleccionado, la pestaña activa, la barra de progreso y el borde del campo enfocado van en `#8A7660`, que sí se distingue sobre blanco. |
| **Sin onda al tocar** | Los botones no hacen la onda típica de Android; cambian de color al pasar el cursor y al presionar. |
| **Foco siempre visible** | Quien navega con teclado ve un contorno alrededor del control activo, a 3 px del borde. |
| **Esquinas PIDI** | 4 px en botones y campos · 6 en chips y calendario · 8 en tarjetas · 12 en diálogos y hojas. |
| **Tamaños cómodos** | Botones y campos de 40 de alto, pero el área que responde al toque es de 48 para que sea fácil de tocar con el dedo. |
| **Campos con etiqueta arriba** | La etiqueta siempre se ve arriba de la caja, no dentro. Con error, la etiqueta y el borde se ponen rojos y aparece el mensaje abajo. Si no hay mensaje propio, dice «Ingresa un valor válido». |
| **Lectores de pantalla** | Con TalkBack o VoiceOver, cada campo se anuncia una sola vez con su nombre y su error. |
| **Tipografía** | Roboto, títulos en Bold. |
| **Siempre los colores PIDI** | En Android 12 o posterior, el teléfono no puede cambiar los colores de la app por los de su fondo de pantalla. |

El detalle de qué componente del XD corresponde a cuál en código, y cuáles están aprobados para producción, está en el [mapa de componentes](docs/mapa-componentes.md).

---

## Para revisar con UX

Aquí están las decisiones que tomó Desarrollo y que UX debería confirmar o corregir.

### 1. Algunos colores no se alcanzaban a distinguir

Para que la app sea accesible, el texto normal necesita un contraste de al menos **4.5:1** contra su fondo, y los bordes e iconos al menos **3:1**. Mientras más alto el número, mejor se lee. Estos casos de la ficha no llegaban y se resolvieron así:

| Qué pide la ficha | Contraste | Qué se hizo |
|---|---|---|
| Texto café `#8A7660` sobre la selección beige (chips, segmentados) | 1.9 (casi no se lee) | Texto en gris oscuro `#262626` (6.8) |
| Texto café `#8A7660` en la pestaña activa | 4.2 | Texto en gris oscuro; la rayita y el icono sí van en café |
| Texto café `#8A7660` en el botón de texto | 4.2 | Texto en café oscuro `#453B30` (10.5) |
| Borde beige del checkbox marcado sobre blanco | 2.2 | Relleno beige con borde café `#8A7660` |
| Borde e icono amarillo de las alertas `#C6A000` | 2.1 | Amarillo más oscuro `#907400` (3.9) |
| Borde e icono azul de los avisos en modo oscuro `#0062B8` | 2.4 | Azul más claro `#73A9D8` (5.8), el que definió Diseño en el maestro Dark |

### 2. El modo oscuro sigue el maestro Dark (propuesta)

Desde la 1.4.0, el modo oscuro usa los colores del maestro XD Dark (`PIDI-M3-Maestro-Dark.xd`), que Diseño armó a partir de las paletas PIDI: fondo `#22222C`, beige oscuro `#DFC2A1` con contenido `#402D12`, contenido activo `#C2A787`, hover `#584327`, pulsado `#725A3D`, anillo de foco `#E5E2E0` y azul informativo `#73A9D8`. Sigue siendo una **propuesta pendiente de validación**: los colores de estado no existen en el arquetipo PIDI.

**Un punto para que UX lo revise:** en el maestro Dark, los contenedores bajos son iguales o más oscuros que el fondo (`#1D1B1A` y `#221F1E` sobre `#22222C`). En las apps, los menús y la barra de navegación inferior usan esos contenedores, así que casi no se distinguen del fondo. Solo los contenedores altos (`#2C2928`, `#373433`) se ven más claros. La 1.3 usaba contenedores un poco más claros que el fondo; si UX prefiere eso, se puede volver.

### 3. Otros puntos

- **Barra de navegación inferior:** la ficha la marca como faltante en PIDI, pero es lo normal en apps móviles y las pantallas de ejemplo la usan.
- **Verde de éxito `#199A56`:** con texto blanco encima llega a 3.5, así que sirve para iconos, bordes y texto grande, pero no para texto normal.
- **Colores calculados:** en [`tokens/pidi-tokens.json`](tokens/pidi-tokens.json), cada color dice si viene del XD claro (`"origen": "pidi"`), del maestro Dark (`"origen": "xd-dark"`) o si se calculó a partir de la paleta PIDI (`"origen": "derivado"`). Los de `xd-dark` y `derivado` son los que hay que validar.

---

## Para desarrollo

<details>
<summary><strong>Instalar en Flutter</strong></summary>

Requiere Flutter 3.47 o posterior (el equipo usa 3.50). En el `pubspec.yaml` de la app:

```yaml
dependencies:
  material_ui: ^1.12.0
  pidi_theme:
    git:
      url: https://github.com/forozco/pidi-m3-apps.git
      path: flutter/pidi_theme
      ref: v1.3.1
```

```dart
import 'package:material_ui/material_ui.dart';
import 'package:pidi_theme/pidi_theme.dart';

MaterialApp(
  theme: PidiTheme.light,
  darkTheme: PidiTheme.dark,
  home: const MiPantalla(),
);
```

Todos los widgets de Material salen con el estilo PIDI. Para los campos de texto usa `PidiTextField`. Detalle en el [README de Flutter](flutter/pidi_theme/README.md).

</details>

<details>
<summary><strong>Instalar en Jetpack Compose</strong></summary>

Requiere Android Gradle Plugin 9 y `compileSdk` 37.1 o mayor. Copia la carpeta [`android/pidi-theme`](android/pidi-theme) junto al módulo `app`:

```kotlin
// settings.gradle.kts
include(":pidi-theme")

// app/build.gradle.kts
dependencies {
    implementation(project(":pidi-theme"))
}
```

```kotlin
setContent {
    PidiTheme {
        PidiFilledButton(onClick = { /* … */ }) { Text("Guardar") }
    }
}
```

Usa los componentes `Pidi*` para botones, selección y campos, y `PidiDefaults` para darle color PIDI al resto. Detalle en el [README de Android](android/pidi-theme/README.md).

</details>

<details>
<summary><strong>Qué hay en cada carpeta</strong></summary>

| Carpeta | Qué es |
|---|---|
| [`flutter/pidi_theme`](flutter/pidi_theme) | Paquete Flutter |
| [`android/pidi-theme`](android/pidi-theme) | Módulo Android para Compose |
| [`flutter/ejemplo_pantallas`](flutter/ejemplo_pantallas) | App de ejemplo con las 9 pantallas; también genera las capturas |
| [`docs/mapa-componentes.md`](docs/mapa-componentes.md) | Componente del XD → componente en código, y cuáles están aprobados |
| [`docs/instrucciones-ia.md`](docs/instrucciones-ia.md) | Reglas para que un asistente de IA haga pantallas PIDI (se copia como `CLAUDE.md` en la app) |
| [`tokens/pidi-tokens.json`](tokens/pidi-tokens.json) | Todos los colores, tipografía, esquinas y medidas en un solo archivo |
| [`tools`](tools) | Scripts que generan el código de las dos librerías a partir de los tokens |

</details>

<details>
<summary><strong>Cambiar un color o una medida</strong></summary>

1. Cambia el valor en `tools/construir_tokens.py` y ejecútalo. Eso reescribe `tokens/pidi-tokens.json`.
2. Ejecuta `python3 tools/generar_temas.py`. Eso reescribe el código de Flutter y de Compose, así que las dos plataformas quedan iguales.
3. Sube la versión en `flutter/pidi_theme/pubspec.yaml` y `android/pidi-theme/build.gradle.kts`, anota el cambio en los dos `CHANGELOG.md` y crea el tag `vX.Y.Z`.

No edites a mano los archivos que dicen «Generado» en la primera línea.

</details>

<details>
<summary><strong>Pruebas y capturas</strong></summary>

```bash
cd flutter/pidi_theme && flutter analyze && flutter test
```

La librería de Android se compila en GitHub Actions con el workflow [Compilar Android](.github/workflows/android.yml). Solo corre a mano, desde la pestaña Actions o con `gh workflow run android.yml`.

Para regenerar las capturas:

```bash
cd flutter/ejemplo_pantallas
flutter test test/capturas_test.dart --update-goldens
cp -r test/capturas/* ../../docs/capturas/
```

</details>

Historial de cambios: [Flutter](flutter/pidi_theme/CHANGELOG.md) · [Android](android/pidi-theme/CHANGELOG.md)
