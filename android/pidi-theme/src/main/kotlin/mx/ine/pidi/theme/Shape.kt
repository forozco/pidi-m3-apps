// Generado desde tokens/pidi-tokens.json v1.4.0 con tools/generar_temas.py. No editar a mano.
package mx.ine.pidi.theme

import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Shapes
import androidx.compose.ui.unit.dp

/** Escala de forma para contenedores (tarjetas, diálogos, hojas, menús). */
internal val PidiShapeScale = Shapes(
    extraSmall = RoundedCornerShape(4.dp),
    small = RoundedCornerShape(6.dp),
    medium = RoundedCornerShape(8.dp),
    large = RoundedCornerShape(12.dp),
    extraLarge = RoundedCornerShape(12.dp),
)

object PidiShapes {
    /**
     * radius-100: 4 dp para botones, botones segmentados, buscador, campos,
     * menús, snackbar y tooltip. Material 3 usa píldora; PIDI no.
     */
    val control = RoundedCornerShape(4.dp)
    /** radius-150: 6 dp para chips, combos y calendario. */
    val chip = RoundedCornerShape(6.dp)
    /** radius-200: 8 dp para tarjetas. */
    val card = RoundedCornerShape(8.dp)
    /** radius-300: 12 dp para diálogos y hojas. */
    val modal = RoundedCornerShape(12.dp)
}
