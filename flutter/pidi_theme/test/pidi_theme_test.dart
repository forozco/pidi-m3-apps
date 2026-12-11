import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidi_theme/pidi_theme.dart';

/// Luminancia relativa (WCAG) para comprobar el orden de las superficies.
double _luz(Color c) => c.computeLuminance();

void main() {
  group('Tema claro', () {
    test('usa los colores PIDI', () {
      final theme = PidiTheme.light;
      expect(theme.colorScheme.primary, const Color(0xFFC5A989));
      expect(theme.colorScheme.onPrimary, const Color(0xFF262626));
      expect(theme.colorScheme.surface, const Color(0xFFFAFAFA));
      expect(theme.extension<PidiColors>()!.accionTexto, const Color(0xFF453B30));
    });

    test('las superficies van de más clara a más oscura', () {
      final cs = PidiTheme.light.colorScheme;
      final escalera = [
        cs.surfaceContainerLowest,
        cs.surfaceContainerLow,
        cs.surfaceContainer,
        cs.surfaceContainerHigh,
        cs.surfaceContainerHighest,
      ];
      for (var i = 1; i < escalera.length; i++) {
        expect(_luz(escalera[i]), lessThan(_luz(escalera[i - 1])), reason: 'nivel $i');
      }
    });
  });

  group('Tema oscuro', () {
    test('usa el fondo PIDI', () {
      expect(PidiTheme.dark.colorScheme.surface, const Color(0xFF22222C));
      expect(PidiTheme.dark.extension<PidiColors>(), PidiColors.dark);
    });

    test('superficies del maestro Dark (1.4.0)', () {
      final cs = PidiTheme.dark.colorScheme;
      // Tarjetas y campos sobre la página usan la superficie (#22222C).
      expect(cs.surfaceContainerLowest, cs.surface);
      expect(cs.surfaceContainerLow, const Color(0xFF1D1B1A));
      expect(cs.surfaceContainer, const Color(0xFF221F1E));
      // Los contenedores altos sí se aclaran respecto al fondo.
      final escalera = [cs.surface, cs.surfaceContainerHigh, cs.surfaceContainerHighest, cs.surfaceBright];
      for (var i = 1; i < escalera.length; i++) {
        expect(_luz(escalera[i]), greaterThan(_luz(escalera[i - 1])), reason: 'nivel $i');
      }
    });

    test('contenido activo, estados y foco del maestro Dark', () {
      final p = PidiColors.dark;
      expect(p.bordeActivo, const Color(0xFFC2A787));
      expect(p.accionHover, const Color(0xFFC2A787));
      expect(p.accionPresionada, const Color(0xFFA78C6D));
      expect(p.estadoHover, const Color(0xFF584327));
      expect(p.estadoPresionado, const Color(0xFF725A3D));
      expect(p.foco, const Color(0xFFE5E2E0));
      expect(p.informativoBorde, const Color(0xFF73A9D8));
    });
  });

  group('Botones (maestro XD v12)', () {
    final theme = PidiTheme.light;
    const cafe = Color(0xFF453B30);

    test('Text usa accionTexto y deshabilitado no se queda en café', () {
      final texto = theme.textButtonTheme.style!.foregroundColor!;
      expect(texto.resolve({}), cafe);
      expect(texto.resolve({WidgetState.disabled}), isNot(cafe));
    });

    test('Outlined: fondo blanco, borde primary y texto onSurface', () {
      final estilo = theme.outlinedButtonTheme.style!;
      expect(estilo.backgroundColor!.resolve({}), const Color(0xFFFFFFFF));
      expect(estilo.foregroundColor!.resolve({}), const Color(0xFF262626));
      expect(estilo.side!.resolve({})!.color, const Color(0xFFC5A989));
      expect(estilo.side!.resolve({WidgetState.hovered})!.color, const Color(0xFF8A7660));
      expect(estilo.backgroundColor!.resolve({WidgetState.hovered}), const Color(0xFFF9F6F3));
    });

    test('Filled: hover y pulsado explícitos', () {
      final fondo = theme.filledButtonTheme.style!.backgroundColor!;
      expect(fondo.resolve({}), const Color(0xFFC5A989));
      expect(fondo.resolve({WidgetState.hovered}), const Color(0xFFB1987B));
      expect(fondo.resolve({WidgetState.pressed}), const Color(0xFF9E876E));
      expect(fondo.resolve({WidgetState.disabled}), const Color(0xFFEBEBEB));
    });

    test('Sin ripple y foco con borde de 2 px pidi-foco', () {
      final estilo = theme.filledButtonTheme.style!;
      expect(estilo.splashFactory, NoSplash.splashFactory);
      expect(estilo.overlayColor!.resolve({WidgetState.pressed}), Colors.transparent);
      final foco = estilo.side!.resolve({WidgetState.focused})!;
      expect(foco.color, const Color(0xFF4D4A48));
      expect(foco.width, 2);
      expect(theme.splashFactory, NoSplash.splashFactory);
    });

    test('Radio 4 en botones', () {
      final forma = theme.filledButtonTheme.style!.shape!.resolve({})! as RoundedRectangleBorder;
      expect(forma.borderRadius, BorderRadius.circular(4));
    });
  });

  group('Indicadores en pidi-borde-activo (contraste 3:1)', () {
    final theme = PidiTheme.light;
    const bordeActivo = Color(0xFF8A7660);

    test('radio seleccionado', () {
      expect(theme.radioTheme.fillColor!.resolve({WidgetState.selected}), bordeActivo);
    });

    test('pestaña activa y progreso', () {
      final indicador = theme.tabBarTheme.indicator! as UnderlineTabIndicator;
      expect(indicador.borderSide.color, bordeActivo);
      expect(indicador.borderSide.width, 4);
      expect(theme.progressIndicatorTheme.color, bordeActivo);
    });

    test('checkbox marcado con borde bordeActivo (el beige da 2.2:1)', () {
      final borde = theme.checkboxTheme.side as WidgetStateBorderSide;
      expect(borde.resolve({WidgetState.selected})!.color, bordeActivo);
      expect(theme.checkboxTheme.fillColor!.resolve({WidgetState.selected}), const Color(0xFFC5A989));
    });

    test('switch encendido con borde bordeActivo', () {
      expect(theme.switchTheme.trackOutlineColor!.resolve({WidgetState.selected}), bordeActivo);
      expect(theme.switchTheme.trackColor!.resolve({WidgetState.selected}), const Color(0xFFC5A989));
    });
  });

  group('Selección beige (maestro v14)', () {
    final theme = PidiTheme.light;
    const beige = Color(0xFFC5A989);
    const sobreBeige = Color(0xFF262626);
    final sel = {WidgetState.selected};

    test('segmentados: beige, hover y presionado PIDI, contenido onPrimary', () {
      final estilo = theme.segmentedButtonTheme.style!;
      expect(estilo.backgroundColor!.resolve(sel), beige);
      expect(estilo.backgroundColor!.resolve({...sel, WidgetState.hovered}), const Color(0xFFB1987B));
      expect(estilo.backgroundColor!.resolve({...sel, WidgetState.pressed}), const Color(0xFF9E876E));
      expect(estilo.foregroundColor!.resolve(sel), sobreBeige);
    });

    test('chips, navegación y listas', () {
      expect(theme.chipTheme.color!.resolve(sel), beige);
      expect(theme.navigationBarTheme.indicatorColor, beige);
      expect(theme.navigationBarTheme.iconTheme!.resolve(sel)!.color, sobreBeige);
      expect(theme.navigationRailTheme.indicatorColor, beige);
      expect(theme.listTileTheme.selectedTileColor, beige);
    });

    test('progreso: pista #EEE5DC e indicador #8A7660', () {
      expect(theme.progressIndicatorTheme.linearTrackColor, const Color(0xFFEEE5DC));
      expect(theme.progressIndicatorTheme.color, const Color(0xFF8A7660));
    });
  });

  test('Anillo de foco a 3 px y mensaje de error PIDI', () {
    expect(PidiDimens.focusOffset, 3);
    expect(PidiDimens.focusWidth, 2);
    expect(PidiTextos.errorPredeterminado, 'Ingresa un valor válido');
  });

  test('Radios PIDI: chip 6, tarjeta 8, diálogo 12', () {
    final theme = PidiTheme.light;
    expect((theme.chipTheme.shape! as RoundedRectangleBorder).borderRadius, BorderRadius.circular(6));
    expect((theme.cardTheme.shape! as RoundedRectangleBorder).borderRadius, BorderRadius.circular(8));
    expect((theme.dialogTheme.shape! as RoundedRectangleBorder).borderRadius, BorderRadius.circular(12));
  });

  test('Tipografía PIDI: títulos en Bold y sin tracking', () {
    final t = PidiTheme.light.textTheme;
    expect(t.headlineMedium!.fontSize, 24);
    expect(t.headlineMedium!.fontWeight, FontWeight.w700);
    expect(t.labelLarge!.fontWeight, FontWeight.w700);
    expect(t.bodyLarge!.letterSpacing, 0);
  });

  group('PidiTextField', () {
    testWidgets('muestra la etiqueta arriba', (tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: PidiTheme.light,
        home: const Scaffold(body: PidiTextField(label: 'Correo electrónico')),
      ));
      expect(find.text('Correo electrónico'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
      final etiqueta = tester.getTopLeft(find.text('Correo electrónico'));
      final caja = tester.getTopLeft(find.byType(TextFormField));
      expect(etiqueta.dy, lessThan(caja.dy));
    });

    testWidgets('el lector de pantalla anuncia un solo campo con la etiqueta', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(MaterialApp(
        theme: PidiTheme.light,
        home: const Scaffold(
          body: PidiTextField(label: 'Correo electrónico', helperText: 'Usa tu correo del INE'),
        ),
      ));

      final campo = tester.getSemantics(find.byType(EditableText));
      expect(campo.flagsCollection.isTextField, isTrue);
      expect(campo.label, contains('Correo electrónico'));

      // La etiqueta visible no aparece como un elemento aparte: en todo el árbol
      // de semántica solo un nodo lleva «Correo electrónico».
      final conEtiqueta = <SemanticsNode>[];
      void recorrer(SemanticsNode n) {
        if (n.label.contains('Correo electrónico')) conEtiqueta.add(n);
        n.visitChildren((h) {
          recorrer(h);
          return true;
        });
      }
      var raiz = campo;
      while (raiz.parent != null) {
        raiz = raiz.parent!;
      }
      recorrer(raiz);
      expect(conEtiqueta, hasLength(1));
      expect(conEtiqueta.single.flagsCollection.isTextField, isTrue);

      semantica.dispose();
    });

    testWidgets('la etiqueta se pone roja con el error del validator', (tester) async {
      final form = GlobalKey<FormState>();
      await tester.pumpWidget(MaterialApp(
        theme: PidiTheme.light,
        home: Scaffold(
          body: Form(
            key: form,
            child: PidiTextField(
              label: 'Correo electrónico',
              validator: (v) => (v == null || v.isEmpty) ? 'Escribe tu correo' : null,
            ),
          ),
        ),
      ));

      Color colorEtiqueta() =>
          tester.widget<Text>(find.text('Correo electrónico')).style!.color!;
      final error = PidiTheme.light.colorScheme.error;

      expect(colorEtiqueta(), isNot(error));
      expect(form.currentState!.validate(), isFalse);
      await tester.pump();
      await tester.pump();
      expect(find.text('Escribe tu correo'), findsOneWidget);
      expect(colorEtiqueta(), error);

      await tester.enterText(find.byType(EditableText), 'ana@ine.mx');
      expect(form.currentState!.validate(), isTrue);
      await tester.pump();
      await tester.pump();
      expect(colorEtiqueta(), isNot(error));
    });
  });

  group('Contraste de bordes e iconos de mensajes (3:1)', () {
    double contraste(Color a, Color b) {
      final la = a.computeLuminance(), lb = b.computeLuminance();
      return ((la > lb ? la : lb) + 0.05) / ((la > lb ? lb : la) + 0.05);
    }

    for (final (nombre, pidi) in [('claro', PidiColors.light), ('oscuro', PidiColors.dark)]) {
      test(nombre, () {
        expect(contraste(pidi.informativoBorde, pidi.informativoFondo), greaterThanOrEqualTo(3));
        expect(contraste(pidi.alertaBorde, pidi.alertaFondo), greaterThanOrEqualTo(3));
      });
    }
  });

  group('PidiTextField sin texto de error propio', () {
    Widget app(Widget campo) =>
        MaterialApp(theme: PidiTheme.light, home: Scaffold(body: campo));

    testWidgets('con error: true muestra «Ingresa un valor válido»', (tester) async {
      await tester.pumpWidget(app(const PidiTextField(label: 'Nombre', error: true)));
      expect(find.text(PidiTextos.errorPredeterminado), findsOneWidget);
      expect(
        tester.widget<Text>(find.text('Nombre')).style!.color,
        PidiTheme.light.colorScheme.error,
      );
    });

    testWidgets('el validator que devuelve cadena vacía usa el mensaje PIDI', (tester) async {
      final form = GlobalKey<FormState>();
      await tester.pumpWidget(app(Form(
        key: form,
        child: PidiTextField(label: 'Nombre', validator: (v) => (v ?? '').isEmpty ? '' : null),
      )));
      expect(form.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text(PidiTextos.errorPredeterminado), findsOneWidget);
    });

    testWidgets('sin error no muestra nada', (tester) async {
      await tester.pumpWidget(app(const PidiTextField(label: 'Nombre')));
      expect(find.text(PidiTextos.errorPredeterminado), findsNothing);
    });
  });

  testWidgets('El menú desplegable mide lo mismo que PidiTextField', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: PidiTheme.light,
      home: Scaffold(
        body: Column(children: [
          const PidiTextField(label: 'Nombre'),
          DropdownMenu<String>(
            initialSelection: 'a',
            dropdownMenuEntries: const [
              DropdownMenuEntry(value: 'a', label: 'Constancia de domicilio'),
              DropdownMenuEntry(value: 'b', label: 'Cambio de datos'),
            ],
          ),
        ]),
      ),
    ));
    final campo = tester
        .getSize(find.descendant(of: find.byType(PidiTextField), matching: find.byType(InputDecorator)))
        .height;
    final menu = tester
        .getSize(find.descendant(of: find.byType(DropdownMenu<String>), matching: find.byType(InputDecorator)))
        .height;
    expect(campo, PidiDimens.textFieldHeight);
    expect(menu, campo);
  });
}
