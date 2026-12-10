// Pantallas de captura de actas hechas con pidi_theme.
//
// Siguen docs/instrucciones-ia.md: colores, tipografía y medidas del tema (nada escrito
// a mano), componentes del mapa y textos de tú. El logotipo de la app se sustituye por
// la marca provisional «ID app» ([IdAppMarca]).
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:pidi_theme/pidi_theme.dart';

// ------------------------------------------------------------------ Piezas comunes

/// Marca provisional de la app: recuadro con el texto «ID app».
/// Sustitúyela por el logotipo definitivo cuando exista.
class IdAppMarca extends StatelessWidget {
  const IdAppMarca.grande({super.key}) : _grande = true;
  const IdAppMarca.chica({super.key}) : _grande = false;

  final bool _grande;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Semantics(
      label: 'ID app',
      image: true,
      child: Container(
        width: _grande ? 208 : 104,
        height: _grande ? 72 : 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: t.colorScheme.surfaceContainerLowest,
          border: Border.all(color: t.colorScheme.outline, width: _grande ? 2 : 1),
          borderRadius: BorderRadius.circular(PidiRadius.control),
        ),
        child: ExcludeSemantics(
          child: Text(
            'ID app',
            style: (_grande ? t.textTheme.headlineMedium : t.textTheme.titleMedium)
                ?.copyWith(color: t.colorScheme.onSurface),
          ),
        ),
      ),
    );
  }
}

/// Logotipo del INE en la versión que contrasta con el tema.
class LogoIne extends StatelessWidget {
  const LogoIne({super.key, this.alto = 24});
  final double alto;

  @override
  Widget build(BuildContext context) {
    final oscuro = Theme.of(context).brightness == Brightness.dark;
    return Image.asset(
      oscuro ? 'assets/ine/ine-blanco.png' : 'assets/ine/ine-color.png',
      height: alto,
      semanticLabel: 'Instituto Nacional Electoral',
    );
  }
}

/// Encabezado de las pantallas internas: cambio de tema, marca y menú.
class ActaEncabezado extends StatelessWidget implements PreferredSizeWidget {
  const ActaEncabezado({super.key, this.onCambiarTema, this.onMenu});

  final ValueChanged<bool>? onCambiarTema;
  final VoidCallback? onMenu;

  @override
  Size get preferredSize => const Size.fromHeight(PidiDimens.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final oscuro = t.brightness == Brightness.dark;
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      leadingWidth: 72,
      leading: Center(
        child: Tooltip(
          message: 'Tema oscuro',
          child: Switch(
            value: oscuro,
            onChanged: onCambiarTema ?? (_) {},
            thumbIcon: WidgetStatePropertyAll(
              Icon(oscuro ? Icons.dark_mode : Icons.light_mode, size: 16),
            ),
          ),
        ),
      ),
      title: const IdAppMarca.chica(),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: PidiSpacing.xs),
          child: TextButton(
            onPressed: onMenu ?? () {},
            style: TextButton.styleFrom(
              foregroundColor: t.colorScheme.onSurface,
              padding: const EdgeInsets.symmetric(horizontal: PidiSpacing.xs),
              minimumSize: const Size(PidiDimens.minTouchTarget, PidiDimens.minTouchTarget),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.menu, size: 24),
                Text('Menú', style: t.textTheme.labelSmall),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Pie institucional.
class ActaPie extends StatelessWidget {
  const ActaPie({super.key});

  @override
  Widget build(BuildContext context) {
    final pidi = context.pidiColors;
    return Container(
      width: double.infinity,
      color: pidi.encabezadoApp,
      padding: const EdgeInsets.symmetric(horizontal: PidiSpacing.md, vertical: PidiSpacing.sm),
      child: SafeArea(
        top: false,
        child: Text(
          '© Derechos Reservados | Instituto Nacional Electoral 2027 | México | Versión 1.0',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: pidi.sobreEncabezadoApp),
        ),
      ),
    );
  }
}

/// Estructura común: encabezado, contenido con desplazamiento y pie al final.
class _ActaPagina extends StatelessWidget {
  const _ActaPagina({required this.children, this.encabezado = true, this.padding});

  final List<Widget> children;
  final bool encabezado;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: encabezado ? const ActaEncabezado() : null,
      body: LayoutBuilder(
        builder: (context, c) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: c.maxHeight),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: padding ?? const EdgeInsets.all(PidiSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
                const ActaPie(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Fila de dos acciones: secundaria a la izquierda y principal a la derecha.
class _Acciones extends StatelessWidget {
  const _Acciones({required this.secundaria, required this.principal});
  final String secundaria;
  final String principal;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: OutlinedButton(onPressed: () {}, child: Text(secundaria))),
        const SizedBox(width: PidiSpacing.entreAcciones),
        Expanded(child: FilledButton(onPressed: () {}, child: Text(principal))),
      ],
    );
  }
}

/// Dato del acta: etiqueta y valor.
class _Dato extends StatelessWidget {
  const _Dato(this.etiqueta, this.valor);
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(etiqueta, style: t.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: PidiSpacing.xxs),
        Text(valor, style: t.textTheme.bodyLarge),
      ],
    );
  }
}

/// Lista desplegable PIDI: etiqueta fija arriba y caja de 40.
class _Desplegable extends StatelessWidget {
  const _Desplegable(this.etiqueta, {this.marcador = 'Selecciona', this.opciones = const []});
  final String etiqueta;
  final String marcador;
  final List<String> opciones;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(etiqueta, style: t.textTheme.labelMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
        const SizedBox(height: PidiSpacing.xxs),
        DropdownMenu<String>(
          expandedInsets: EdgeInsets.zero,
          hintText: marcador,
          dropdownMenuEntries: [
            for (final o in opciones) DropdownMenuEntry(value: o, label: o),
          ],
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------ 1. Bienvenida

class ActaBienvenidaPantalla extends StatelessWidget {
  const ActaBienvenidaPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _FondoSplash(t.brightness, t.colorScheme)),
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IdAppMarca.grande(),
                SizedBox(height: PidiSpacing.lg),
                LogoIne(alto: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Fondo de la bienvenida: dos rombos con degradado (docs/recursos/splash-*.svg).
///
/// Reproduce el SVG de Diseño (414 × 896) y lo escala para cubrir la pantalla.
/// Claro: base #F6F2ED y degradado de blanco al 10 % a `primaryContainer` (#EEE5DC).
/// Oscuro (propuesta): base `surface` (#22222C) y degradado hacia #34302E.
class _FondoSplash extends CustomPainter {
  _FondoSplash(this.brillo, this.cs);

  final Brightness brillo;
  final ColorScheme cs;

  // Colores propios de la ilustración de Diseño (no son roles del tema).
  static const _baseClaro = Color(0xFFF6F2ED);
  static const _finOscuro = Color(0xFF34302E);

  static const _ancho = 414.0;
  static const _alto = 896.0;
  static const _rombo = Size(345.539, 1005.355);

  @override
  void paint(Canvas canvas, Size size) {
    final oscuro = brillo == Brightness.dark;
    final base = oscuro ? cs.surface : _baseClaro;
    final inicio = (oscuro ? cs.surface : const Color(0xFFFFFFFF)).withValues(alpha: 0.102);
    final fin = oscuro ? _finOscuro : cs.primaryContainer;

    canvas.drawRect(Offset.zero & size, Paint()..color = base);

    // Cubre la pantalla como «object-fit: cover».
    final escala = size.width / _ancho > size.height / _alto ? size.width / _ancho : size.height / _alto;
    canvas.save();
    canvas.translate((size.width - _ancho * escala) / 2, (size.height - _alto * escala) / 2);
    canvas.scale(escala);
    canvas.clipRect(const Rect.fromLTWH(0, 0, _ancho, _alto));

    void rombo(double x, double y, double grados) {
      final r = Offset.zero & _rombo;
      final pintura = Paint()
        ..shader = _degradado(r, inicio, fin);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(grados * 3.141592653589793 / 180);
      canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(15)), pintura);
      canvas.restore();
    }

    rombo(-258.471, 1580.613, -135);
    rombo(685.702, -649.455, 45);
    canvas.restore();
  }

  // Degradado del SVG: de (0.001, 0.033) a (1.029, 0.026) del rectángulo.
  Shader _degradado(Rect r, Color inicio, Color fin) => ui.Gradient.linear(
        Offset(r.width * 0.001, r.height * 0.033),
        Offset(r.width * 1.029, r.height * 0.026),
        [inicio, fin],
      );

  @override
  bool shouldRepaint(_FondoSplash old) => old.brillo != brillo || old.cs != cs;
}

// ------------------------------------------------------------------ 2. Inicio de sesión

class ActaInicioSesionPantalla extends StatelessWidget {
  const ActaInicioSesionPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return _ActaPagina(
      encabezado: false,
      padding: const EdgeInsets.fromLTRB(PidiSpacing.md, PidiSpacing.xxl, PidiSpacing.md, PidiSpacing.lg),
      children: [
        const Center(child: IdAppMarca.grande()),
        const SizedBox(height: PidiSpacing.xl),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(PidiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Ingresa tu Cuenta Única de Acceso', style: t.textTheme.headlineSmall),
                const SizedBox(height: PidiSpacing.md),
                Text(
                  'Dato obligatorio*',
                  style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: PidiSpacing.sm),
                const PidiTextField(
                  label: 'Usuario',
                  obligatorio: true,
                  hintText: 'Usuario.123',
                  textInputAction: TextInputAction.next,
                  autofillHints: [AutofillHints.username],
                ),
                const SizedBox(height: PidiSpacing.md),
                const PidiTextField(
                  label: 'Contraseña',
                  obligatorio: true,
                  hintText: 'Contraseña',
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  autofillHints: [AutofillHints.password],
                ),
                const SizedBox(height: PidiSpacing.lg),
                // Deshabilitado hasta capturar usuario y contraseña.
                const FilledButton(onPressed: null, child: Text('Iniciar sesión')),
              ],
            ),
          ),
        ),
        const SizedBox(height: PidiSpacing.xl),
        const Center(child: LogoIne(alto: 22)),
      ],
    );
  }
}

// ------------------------------------------------------------------ 3. Código QR

class ActaCodigoQrPantalla extends StatelessWidget {
  const ActaCodigoQrPantalla({super.key, this.usuario = 'Usuario.123'});
  final String usuario;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return _ActaPagina(
      padding: const EdgeInsets.fromLTRB(PidiSpacing.xl, PidiSpacing.xl, PidiSpacing.xl, PidiSpacing.xxl),
      children: [
        Text('¡Hola!', textAlign: TextAlign.center, style: t.textTheme.headlineMedium),
        const SizedBox(height: PidiSpacing.xxs),
        Text(
          usuario,
          textAlign: TextAlign.center,
          style: t.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w400,
            color: t.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 96),
        Text(
          '¿El acta cuenta con Código QR?',
          textAlign: TextAlign.center,
          style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: PidiSpacing.xl),
        FilledButton(onPressed: () {}, child: const Text('Sí')),
        const SizedBox(height: PidiSpacing.md),
        OutlinedButton(onPressed: () {}, child: const Text('No')),
        const SizedBox(height: 120),
      ],
    );
  }
}

// ------------------------------------------------------------------ 4. Verificar datos

class ActaVerificarDatosPantalla extends StatelessWidget {
  const ActaVerificarDatosPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return _ActaPagina(
      padding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.all(PidiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Verifica que los datos del acta sean correctos', style: t.textTheme.headlineSmall),
              const SizedBox(height: PidiSpacing.lg),
              const _Dato('Tipo de acta', '3-Diputados MR'),
              const SizedBox(height: PidiSpacing.md),
              const _Dato('Entidad', '21-Puebla'),
              const SizedBox(height: PidiSpacing.md),
              const _Dato('Distrito', '01-Huachinango de Degollado'),
            ],
          ),
        ),
        Container(
          color: t.colorScheme.surfaceContainer,
          padding: const EdgeInsets.all(PidiSpacing.lg),
          child: const Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _Dato('Sección', '1234')),
                  Expanded(child: _Dato('Tipo de casilla', 'Básica')),
                ],
              ),
              SizedBox(height: PidiSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _Dato('Nº Casilla', '1')),
                  Expanded(child: _Dato('Extraordinaria/Contigua', '0000')),
                ],
              ),
              SizedBox(height: PidiSpacing.xl),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(PidiSpacing.lg, PidiSpacing.xl, PidiSpacing.lg, PidiSpacing.lg),
          child: _Acciones(secundaria: 'Editar', principal: 'Continuar'),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------ 5. Instrucciones de la fotografía

class ActaInstruccionesFotoPantalla extends StatelessWidget {
  const ActaInstruccionesFotoPantalla({super.key});

  static const _indicaciones = [
    'Asegúrate de que el acta esté bien iluminada.',
    'Ajusta la cámara hasta que el acta completa quede dentro del recuadro.',
    'Verifica que todos los datos se lean con claridad.',
  ];

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cs = t.colorScheme;
    return _ActaPagina(
      padding: EdgeInsets.zero,
      children: [
        Container(
          color: cs.surfaceContainer,
          padding: const EdgeInsets.fromLTRB(PidiSpacing.lg, PidiSpacing.lg, PidiSpacing.lg, PidiSpacing.xl),
          child: Column(
            children: [
              Text('Fotografía del acta', textAlign: TextAlign.center, style: t.textTheme.headlineSmall),
              const SizedBox(height: PidiSpacing.lg),
              const _IlustracionActa(),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(PidiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Para que la aplicación tome la foto automáticamente, sigue estas indicaciones:',
                style: t.textTheme.titleLarge,
              ),
              const SizedBox(height: PidiSpacing.md),
              for (final texto in _indicaciones)
                Padding(
                  padding: const EdgeInsets.only(bottom: PidiSpacing.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 7, right: PidiSpacing.sm),
                        child: Icon(Icons.circle, size: 6, color: cs.onSurface),
                      ),
                      Expanded(child: Text(texto, style: t.textTheme.bodyMedium)),
                    ],
                  ),
                ),
              const SizedBox(height: PidiSpacing.lg),
              const _Acciones(secundaria: 'Regresar', principal: 'Continuar'),
            ],
          ),
        ),
      ],
    );
  }
}

/// Ilustración provisional del acta enfocada por la cámara (iconos del tema).
class _IlustracionActa extends StatelessWidget {
  const _IlustracionActa();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Acta dentro del recuadro de la cámara',
      image: true,
      child: Container(
        width: 232,
        height: 176,
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant),
          borderRadius: BorderRadius.circular(PidiRadius.tarjeta),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.document_scanner, size: 112, color: cs.onSurfaceVariant),
            Positioned(
              top: PidiSpacing.md,
              right: PidiSpacing.lg,
              child: Container(
                decoration: BoxDecoration(color: cs.surfaceContainerLowest, shape: BoxShape.circle),
                child: Icon(Icons.check_circle, size: 48, color: context.pidiColors.success),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------ 6. Captura de datos

class ActaCapturaDatosPantalla extends StatelessWidget {
  const ActaCapturaDatosPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return _ActaPagina(
      children: [
        Text('Captura los datos del acta', textAlign: TextAlign.center, style: t.textTheme.headlineSmall),
        const SizedBox(height: PidiSpacing.lg),
        const _Desplegable('Tipo de acta', opciones: ['3-Diputados MR', '2-Senadurías MR']),
        const SizedBox(height: PidiSpacing.md),
        const _Desplegable('Entidad', opciones: ['21-Puebla']),
        const SizedBox(height: PidiSpacing.md),
        const _Desplegable('Distrito', opciones: ['01-Huachinango de Degollado']),
        const SizedBox(height: PidiSpacing.md),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _Desplegable('Sección', marcador: '0000')),
            SizedBox(width: PidiSpacing.md),
            Expanded(child: _Desplegable('Tipo de casilla')),
          ],
        ),
        const SizedBox(height: PidiSpacing.md),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _Desplegable('Nº Casilla', marcador: '0000')),
            SizedBox(width: PidiSpacing.md),
            Expanded(child: _Desplegable('Extraordinaria/Contigua', marcador: '0000')),
          ],
        ),
        const SizedBox(height: PidiSpacing.xxl),
        const _Acciones(secundaria: 'Regresar', principal: 'Continuar'),
      ],
    );
  }
}
