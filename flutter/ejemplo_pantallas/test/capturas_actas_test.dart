// Capturas de las pantallas de captura de actas (marca provisional «ID app») en claro y oscuro,
// tamaño de teléfono (412 x 915).
//
//   flutter test test/capturas_actas_test.dart --update-goldens
//
// Las imágenes quedan en test/capturas/captura-actas/. Cópialas a docs/capturas/captura-actas/.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pidi_ejemplo_pantallas/captura_actas.dart';
import 'package:pidi_theme/pidi_theme.dart';

Future<void> _cargarFuentes() async {
  final raiz = Platform.environment['FLUTTER_ROOT'] ??
      File(Platform.resolvedExecutable).parent.parent.parent.parent.parent.path;
  final dir = '$raiz/bin/cache/artifacts/material_fonts';
  Future<void> cargar(String familia, List<String> archivos) async {
    final loader = FontLoader(familia);
    for (final a in archivos) {
      final bytes = File('$dir/$a').readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  await cargar('Roboto', ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf']);
  await cargar('MaterialIcons', ['MaterialIcons-Regular.otf']);
}

final _casos = <(String, Widget)>[
  ('01-bienvenida', const ActaBienvenidaPantalla()),
  ('02-inicio-sesion', const ActaInicioSesionPantalla()),
  ('03-codigo-qr', const ActaCodigoQrPantalla()),
  ('04-verificar-datos', const ActaVerificarDatosPantalla()),
  ('05-instrucciones-foto', const ActaInstruccionesFotoPantalla()),
  ('06-captura-datos', const ActaCapturaDatosPantalla()),
];

void main() {
  setUpAll(_cargarFuentes);

  for (final (tema, datos) in [('claro', PidiTheme.light), ('oscuro', PidiTheme.dark)]) {
    for (final (nombre, pantalla) in _casos) {
      testWidgets('actas $nombre $tema', (tester) async {
        tester.view.physicalSize = const Size(412 * 3, 915 * 3);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: datos,
          home: pantalla,
        ));
        // Carga las imágenes de assets (logotipo del INE) antes de capturar.
        await tester.runAsync(() async {
          for (final e in find.byType(Image).evaluate()) {
            await precacheImage((e.widget as Image).image, e);
          }
        });
        await tester.pumpAndSettle();
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('capturas/captura-actas/$tema/$nombre.png'),
        );
      });
    }
  }
}
