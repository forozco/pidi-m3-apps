"""Genera las capturas de las pantallas de captura de actas (marca «ID app») en claro y oscuro.

Dibuja cada pantalla con los tokens de pidi-tokens.json (paquete PIDI-M3-apps 1.3.1)
y las medidas de los componentes de Material 3 que configura pidi_theme, con las mismas
fuentes que usa la prueba de capturas de Flutter (Roboto y MaterialIcons del SDK).
Tamaño de teléfono 412 x 915 a 3x, como docs/capturas.
"""
import asyncio
import json
import sys
from pathlib import Path

from playwright.async_api import async_playwright

RAIZ = Path(sys.argv[1])            # carpeta pidi-m3-apps
SALIDA = Path(sys.argv[2])          # carpeta de capturas de salida
AQUI = Path(sys.argv[3]) if len(sys.argv) > 3 else Path(__file__).resolve().parent
TOK = json.loads((RAIZ / 'tokens' / 'pidi-tokens.json').read_text(encoding='utf-8'))
INE = RAIZ / 'flutter' / 'ejemplo_pantallas' / 'assets' / 'ine'

ICONOS = {'light_mode': '', 'dark_mode': '', 'menu': '',
          'arrow_drop_down': '', 'document_scanner': '',
          'check_circle': '', 'circle': ''}


def css_tema(m):
    s = {k: v['valor'] for k, v in TOK['color']['esquemas'][m].items()}
    e = {k: v['valor'] for k, v in TOK['color']['extendidos'][m].items()}
    v = {**{f'cs-{k}': c for k, c in s.items()}, **{f'p-{k}': c for k, c in e.items()}}
    return ';'.join(f'--{k}:{c}' for k, c in v.items())


def css_tipo():
    out = []
    for k, t in TOK['tipografia']['escala'].items():
        out.append(f'.t-{k}{{font-size:{t["tamano"]}px;line-height:{t["alturaLinea"]}px;'
                   f'font-weight:{t["peso"]};letter-spacing:{t["tracking"]}px}}')
    return '\n'.join(out)


def icono(nombre, tam=24, color='currentColor', extra=''):
    return f'<span class="ico" style="font-size:{tam}px;color:{color};{extra}">{ICONOS[nombre]}</span>'


BASE_CSS = """
@font-face{font-family:Roboto;src:url(fonts/Roboto-Regular.ttf);font-weight:400}
@font-face{font-family:Roboto;src:url(fonts/Roboto-Medium.ttf);font-weight:500}
@font-face{font-family:Roboto;src:url(fonts/Roboto-Bold.ttf);font-weight:700}
@font-face{font-family:MaterialIcons;src:url(fonts/MaterialIcons-Regular.otf)}
*{box-sizing:border-box;margin:0;padding:0}
html,body{width:412px;height:915px;overflow:hidden}
body{font-family:Roboto;background:var(--cs-surface);color:var(--cs-onSurface);-webkit-font-smoothing:antialiased}
.ico{font-family:MaterialIcons;line-height:1;display:inline-block;font-feature-settings:'liga'}
.pantalla{height:915px;display:flex;flex-direction:column;overflow:hidden}
.desplazable{flex:1;display:flex;flex-direction:column;min-height:0}
.contenido{flex:1}
/* AppBar PIDI: 64, superficie con borde inferior */
.appbar{height:64px;flex:none;display:flex;align-items:center;justify-content:space-between;
  background:var(--cs-surface);border-bottom:1px solid var(--cs-outlineVariant);padding:0 8px 0 10px;position:relative}
.appbar .centro{position:absolute;left:50%;top:50%;transform:translate(-50%,-50%)}
/* Switch M3 con icono en el pulgar */
.switch{width:52px;height:32px;border-radius:16px;position:relative;margin:0 0 0 0}
.switch.off{background:var(--cs-surfaceContainerHighest);border:2px solid var(--cs-outline)}
.switch.on{background:var(--cs-primary);border:2px solid var(--p-bordeActivo)}
.switch .pulgar{position:absolute;top:2px;width:24px;height:24px;border-radius:12px;display:grid;place-items:center}
.switch.off .pulgar{left:2px;background:var(--cs-outline);color:var(--cs-surfaceContainerHighest)}
.switch.on .pulgar{right:2px;background:var(--cs-onPrimary);color:var(--cs-primary)}
.menu{width:56px;height:48px;display:flex;flex-direction:column;align-items:center;justify-content:center;color:var(--cs-onSurface)}
/* Marca provisional */
.marca{display:grid;place-items:center;background:var(--cs-surfaceContainerLowest);border-radius:4px;color:var(--cs-onSurface)}
.marca.g{width:208px;height:72px;border:2px solid var(--cs-outline)}
.marca.c{width:104px;height:36px;border:1px solid var(--cs-outline)}
/* Botones PIDI */
.btn{height:40px;border-radius:4px;display:flex;align-items:center;justify-content:center;padding:0 16px;
  font-size:14px;line-height:20.3px;font-weight:700}
.btn.filled{background:var(--cs-primary);color:var(--cs-onPrimary)}
.btn.filled.dis{background:var(--p-inactivoFondo);color:var(--p-inactivoTexto)}
.btn.outlined{background:var(--cs-surfaceContainerLowest);color:var(--cs-onSurface);border:1px solid var(--cs-primary)}
.acciones{display:flex;gap:20px}.acciones .btn{flex:1}
/* Campos PIDI */
.etq{font-size:12px;line-height:16.8px;font-weight:500;color:var(--cs-onSurfaceVariant);margin-bottom:4px}
.etq .ast{color:var(--cs-error)}
.caja{height:40px;border:1px solid var(--cs-outline);border-radius:4px;background:var(--cs-surfaceContainerLowest);
  display:flex;align-items:center;justify-content:space-between;padding:0 4px 0 12px;font-size:16px;line-height:24px;color:var(--cs-onSurfaceVariant)}
.card{background:var(--cs-surfaceContainerLowest);border:1px solid var(--cs-outlineVariant);border-radius:8px;padding:24px}
.pie{flex:none;background:var(--p-encabezadoApp);color:var(--p-sobreEncabezadoApp);text-align:center;
  font-size:12px;line-height:16.8px;padding:12px 16px}
.dato .e{font-size:14px;line-height:20.3px;font-weight:700}
.dato .v{font-size:16px;line-height:24px;margin-top:4px}
.gris{background:var(--cs-surfaceContainer)}
"""


def encabezado(m):
    sw = ('<div class="switch on"><div class="pulgar">' + icono('dark_mode', 16) + '</div></div>' if m == 'dark'
          else '<div class="switch off"><div class="pulgar">' + icono('light_mode', 16) + '</div></div>')
    return (f'<div class="appbar">{sw}<div class="centro"><div class="marca c t-titleMedium">ID app</div></div>'
            f'<div class="menu">{icono("menu", 24)}<span class="t-labelSmall">Menú</span></div></div>')


PIE = '<div class="pie">© Derechos Reservados | Instituto Nacional Electoral 2027 | México | Versión 1.0</div>'


def pagina(m, cuerpo, con_encabezado=True):
    return (('' if not con_encabezado else encabezado(m)) +
            f'<div class="desplazable"><div class="contenido">{cuerpo}</div>{PIE}</div>')


def logo_ine(m, alto):
    src = 'ine-blanco.png' if m == 'dark' else 'ine-color.png'
    return f'<img src="ine/{src}" style="height:{alto}px;display:block;margin:0 auto">'


def campo(etq, hint, obligatorio=False):
    ast = '<span class="ast"> *</span>' if obligatorio else ''
    return f'<div class="etq">{etq}{ast}</div><div class="caja">{hint}</div>'


def desplegable(etq, hint='Selecciona'):
    return (f'<div><div class="etq">{etq}</div><div class="caja"><span>{hint}</span>'
            f'{icono("arrow_drop_down", 24, "var(--cs-onSurfaceVariant)")}</div></div>')


def dato(e, v):
    return f'<div class="dato"><div class="e">{e}</div><div class="v">{v}</div></div>'


def pantallas(m):
    fondo = 'splash-oscuro.svg' if m == 'dark' else 'splash-claro.svg'
    yield '01-bienvenida', (
        f'<img src="recursos/{fondo}" style="position:absolute;inset:0;width:412px;height:915px;object-fit:cover">'
        '<div style="position:relative;height:915px;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:24px">'
        '<div class="marca g t-headlineMedium">ID app</div>' + logo_ine(m, 24) + '</div>')

    yield '02-inicio-sesion', pagina(m, (
        '<div style="padding:48px 16px 24px">'
        '<div style="display:flex;justify-content:center"><div class="marca g t-headlineMedium">ID app</div></div>'
        '<div class="card" style="margin-top:32px">'
        '<div class="t-headlineSmall">Ingresa tu Cuenta Única de Acceso</div>'
        '<div class="t-bodySmall" style="margin-top:16px;color:var(--cs-onSurfaceVariant)">Dato obligatorio*</div>'
        '<div style="margin-top:12px">' + campo('Usuario', 'Usuario.123', True) + '</div>'
        '<div style="margin-top:16px">' + campo('Contraseña', 'Contraseña', True) + '</div>'
        '<div class="btn filled dis" style="margin-top:24px">Iniciar sesión</div>'
        '</div><div style="margin-top:32px">' + logo_ine(m, 22) + '</div></div>'), con_encabezado=False)

    yield '03-codigo-qr', pagina(m, (
        '<div style="padding:32px 32px 48px;text-align:center">'
        '<div class="t-headlineMedium">¡Hola!</div>'
        '<div class="t-titleLarge" style="font-weight:400;margin-top:4px;color:var(--cs-onSurfaceVariant)">Usuario.123</div>'
        '<div class="t-titleLarge" style="font-weight:400;margin-top:96px">¿El acta cuenta con Código QR?</div>'
        '<div class="btn filled" style="margin-top:32px">Sí</div>'
        '<div class="btn outlined" style="margin-top:16px">No</div></div>'))

    yield '04-verificar-datos', pagina(m, (
        '<div style="padding:24px">'
        '<div class="t-headlineSmall">Verifica que los datos del acta sean correctos</div>'
        '<div style="margin-top:24px">' + dato('Tipo de acta', '3-Diputados MR') + '</div>'
        '<div style="margin-top:16px">' + dato('Entidad', '21-Puebla') + '</div>'
        '<div style="margin-top:16px">' + dato('Distrito', '01-Huachinango de Degollado') + '</div></div>'
        '<div class="gris" style="padding:24px 24px 56px">'
        '<div style="display:flex"><div style="flex:1">' + dato('Sección', '1234') + '</div><div style="flex:1">' + dato('Tipo de casilla', 'Básica') + '</div></div>'
        '<div style="display:flex;margin-top:16px"><div style="flex:1">' + dato('Nº Casilla', '1') + '</div><div style="flex:1">' + dato('Extraordinaria/Contigua', '0000') + '</div></div></div>'
        '<div style="padding:32px 24px 24px"><div class="acciones"><div class="btn outlined">Editar</div><div class="btn filled">Continuar</div></div></div>'))

    bullets = ''.join(
        f'<div style="display:flex;margin-bottom:12px"><span style="padding:7px 12px 0 0">{icono("circle", 6)}</span>'
        f'<span class="t-bodyMedium">{x}</span></div>'
        for x in ['Asegúrate de que el acta esté bien iluminada.',
                  'Ajusta la cámara hasta que el acta completa quede dentro del recuadro.',
                  'Verifica que todos los datos se lean con claridad.'])
    ilustr = ('<div style="width:232px;height:176px;margin:24px auto 0;position:relative;display:grid;place-items:center;'
              'background:var(--cs-surfaceContainerHighest);border:1px solid var(--cs-outlineVariant);border-radius:8px">'
              + icono('document_scanner', 112, 'var(--cs-onSurfaceVariant)') +
              '<div style="position:absolute;top:16px;right:24px;width:48px;height:48px;border-radius:24px;'
              'background:var(--cs-surfaceContainerLowest);display:grid;place-items:center">'
              + icono('check_circle', 48, 'var(--p-success)') + '</div></div>')
    yield '05-instrucciones-foto', pagina(m, (
        '<div class="gris" style="padding:24px 24px 32px;text-align:center">'
        '<div class="t-headlineSmall">Fotografía del acta</div>' + ilustr + '</div>'
        '<div style="padding:24px"><div class="t-titleLarge">Para que la aplicación tome la foto automáticamente, sigue estas indicaciones:</div>'
        '<div style="margin-top:16px">' + bullets + '</div>'
        '<div class="acciones" style="margin-top:24px"><div class="btn outlined">Regresar</div><div class="btn filled">Continuar</div></div></div>'))

    yield '06-captura-datos', pagina(m, (
        '<div style="padding:24px">'
        '<div class="t-headlineSmall" style="text-align:center">Captura los datos del acta</div>'
        '<div style="margin-top:24px">' + desplegable('Tipo de acta') + '</div>'
        '<div style="margin-top:16px">' + desplegable('Entidad') + '</div>'
        '<div style="margin-top:16px">' + desplegable('Distrito') + '</div>'
        '<div style="display:flex;gap:16px;margin-top:16px"><div style="flex:1">' + desplegable('Sección', '0000') +
        '</div><div style="flex:1">' + desplegable('Tipo de casilla') + '</div></div>'
        '<div style="display:flex;gap:16px;margin-top:16px"><div style="flex:1">' + desplegable('Nº Casilla', '0000') +
        '</div><div style="flex:1">' + desplegable('Extraordinaria/Contigua', '0000') + '</div></div>'
        '<div class="acciones" style="margin-top:48px"><div class="btn outlined">Regresar</div><div class="btn filled">Continuar</div></div></div>'))


async def main():
    trabajo = AQUI / 'html'
    trabajo.mkdir(exist_ok=True)
    (trabajo / 'fonts').exists() or (trabajo / 'fonts').symlink_to(AQUI / 'fonts')
    (trabajo / 'ine').exists() or (trabajo / 'ine').symlink_to(INE)
    (trabajo / 'recursos').exists() or (trabajo / 'recursos').symlink_to(RAIZ / 'docs' / 'recursos')
    async with async_playwright() as p:
        b = await p.chromium.launch()
        pg = await b.new_page(viewport={'width': 412, 'height': 915}, device_scale_factor=3)
        for m, carpeta in [('light', 'claro'), ('dark', 'oscuro')]:
            (SALIDA / carpeta).mkdir(parents=True, exist_ok=True)
            for nombre, cuerpo in pantallas(m):
                html = (f'<!DOCTYPE html><html><head><meta charset="utf-8"><style>{BASE_CSS}\n{css_tipo()}'
                        f'\n:root{{{css_tema(m)}}}</style></head><body><div class="pantalla">{cuerpo}</div></body></html>')
                f = trabajo / f'{carpeta}-{nombre}.html'
                f.write_text(html, encoding='utf-8')
                await pg.goto(f.as_uri())
                await pg.evaluate('document.fonts.ready')
                await pg.wait_for_timeout(150)
                await pg.screenshot(path=str(SALIDA / carpeta / f'{nombre}.png'))
                print(carpeta, nombre)
        await b.close()

asyncio.run(main())
