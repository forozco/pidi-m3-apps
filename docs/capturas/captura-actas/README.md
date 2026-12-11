# Capturas · Captura de actas (marca provisional «ID app»)

Seis pantallas del flujo de captura de actas, en tema claro y oscuro, a 412 × 915 (3x):

| Archivo | Pantalla |
|---|---|
| 01-bienvenida | Bienvenida con la marca y el logotipo del INE |
| 02-inicio-sesion | Ingreso con Cuenta Única de Acceso |
| 03-codigo-qr | ¿El acta cuenta con código QR? |
| 04-verificar-datos | Verificación de los datos del acta |
| 05-instrucciones-foto | Indicaciones para la fotografía del acta |
| 06-captura-datos | Captura manual de los datos del acta |

El logotipo de la app es el recuadro provisional **ID app** (`IdAppMarca` en `flutter/ejemplo_pantallas/lib/captura_actas.dart`).

## Cómo se generaron

Estas imágenes se dibujaron con los tokens de `tokens/pidi-tokens.json` (1.3.1), las medidas de los componentes que configura `pidi_theme` y las mismas fuentes que usa la prueba de capturas de Flutter (Roboto y MaterialIcons del SDK), con `tools/capturas_previa/generar_previa.py`.

Para sustituirlas por las capturas renderizadas por Flutter con la librería:

```
cd flutter/ejemplo_pantallas
flutter test test/capturas_actas_test.dart --update-goldens
cp -r test/capturas/captura-actas/* ../../docs/capturas/captura-actas/
```

Los nombres de archivo coinciden, así que las de Flutter reemplazan a estas.

## Fondo de la bienvenida

El fondo de rombos viene del SVG de Diseño (`docs/recursos/splash-claro.svg`). La versión oscura (`docs/recursos/splash-oscuro.svg`) es una **propuesta pendiente de validación de Diseño**: base `#22222C` (fondo oscuro PIDI) y degradado hacia `#34302E`, con un contraste entre base y rombo parecido al del claro. En Flutter lo dibuja `_FondoSplash` en `captura_actas.dart`, sin dependencias nuevas.

## Diferencias con el diseño original

- **Etiquetas de campo sin icono** (usuario, candado) y **sin botón para mostrar la contraseña**: `PidiTextField` no tiene iconos al inicio ni al final. Si se necesitan, hay que agregarlos a la librería.
- **Ilustración del acta provisional**: se usa un icono de escáner con una marca de éxito en lugar de la ilustración del diseño.
- **Textos de los campos y etiquetas** con el estilo PIDI (etiqueta `labelMedium` arriba de la caja de 40).
