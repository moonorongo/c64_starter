// ---------------------------------------------------------------------------
// Lectura de teclado (CIA1) y estado del personaje
// ---------------------------------------------------------------------------
// Teclas:
//   W = arriba       S = abajo
//   A = izquierda    D = derecha
//   J = punetazo     K = salto
//
// Matriz de teclado C64 (fila en CIA1 PA, columna en CIA1 PB, activo a 0):
//   W: fila 1, bit 1    A: fila 1, bit 2    S: fila 1, bit 5
//   D: fila 2, bit 2
//   J: fila 4, bit 2    K: fila 4, bit 5
//
// Debug visual:
//   borde  ($D020) = main_character_status_movement (combinacion de bits)
//   fondo  ($D021) = main_character_status_animation (1-4)

// Bits de movimiento
.const MOVEMENT_LEFT  = %00000001
.const MOVEMENT_RIGHT = %00000010
.const MOVEMENT_UP    = %00000100
.const MOVEMENT_DOWN  = %00001000

// Estados de animacion
.const ANIMATION_LEFT  = 1
.const ANIMATION_RIGHT = 2
.const ANIMATION_UP    = 3
.const ANIMATION_DOWN  = 4

// Procesa una tecla de movimiento ya leida en input_row_state.
// Si esta pulsada (bit a 0), activa su bit de movimiento y, si es una
// pulsacion nueva, actualiza la animacion (ultima tecla pulsada).
.macro read_movement_key(col_mask, move_bit, animation_state) {
  lda input_row_state
  and #col_mask
  bne !done+
  tya
  ora #move_bit
  tay
  lda input_previous_movement
  and #move_bit
  bne !done+
  lda #animation_state
  sta main_character_status_animation
!done:
}

// CIA1: PA como salida (seleccion de fila), PB como entrada (columnas)
lda #$FF
sta CIA1_DDR_A_DC02
lda #$00
sta CIA1_DDR_B_DC03

// Limpiar estados que se recalculan cada frame
lda #$00
sta main_character_status_punch
sta main_character_status_jump

// Y acumula el estado de movimiento de este frame
ldy #$00

// --- Fila 1: W, A, S ---
lda #%11111101
sta CIA1_PORT_A_DC00
lda CIA1_PORT_B_DC01
sta input_row_state

read_movement_key(%00000010, MOVEMENT_UP,    ANIMATION_UP)
read_movement_key(%00000100, MOVEMENT_LEFT,  ANIMATION_LEFT)
read_movement_key(%00100000, MOVEMENT_DOWN,  ANIMATION_DOWN)

// --- Fila 2: D ---
lda #%11111011
sta CIA1_PORT_A_DC00
lda CIA1_PORT_B_DC01
sta input_row_state

read_movement_key(%00000100, MOVEMENT_RIGHT, ANIMATION_RIGHT)

// --- Fila 4: J (punetazo), K (salto) ---
lda #%11101111
sta CIA1_PORT_A_DC00
lda CIA1_PORT_B_DC01
sta input_row_state

// J = punetazo (bit 2 a 0)
lda input_row_state
and #%00000100
bne j_key_done
lda #$01
sta main_character_status_punch
j_key_done:

// K = salto (bit 5 a 0)
lda input_row_state
and #%00100000
bne k_key_done
lda #$01
sta main_character_status_jump
k_key_done:

// Guardar estado de movimiento y memoria para detectar pulsaciones nuevas
sty main_character_status_movement
sty input_previous_movement

// Debug visual: movimiento -> borde, animacion -> fondo
// lda main_character_status_movement
// sta VIC_BACKGROUND_D020
// lda main_character_status_animation
// sta VIC_BACKGROUND_D021
