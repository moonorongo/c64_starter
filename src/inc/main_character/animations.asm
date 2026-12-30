// ---------------------------------------------------------------------------
// Movimiento y animacion del personaje principal
// ---------------------------------------------------------------------------
// El personaje esta formado por dos sprites superpuestos:
//   sprite 0 (par): monocromo, contorno, encima
//   sprite 1 (impar): multicolor, debajo
// Cada frame de animacion es una pareja de sprites consecutivos.
// La tabla guarda el puntero del sprite multicolor (impar); el monocromo
// siempre es el siguiente bloque (+1).
//
// Actualizaciones por frame:
//   - Movimiento: 1 pixel cada 2 actualizaciones de pantalla.
//   - Animacion: cambia de frame cada 8 actualizaciones (frame 1 <-> 2).

// Limites de la zona visible en coordenadas VIC (sprite 24x21).
.const CHARACTER_MIN_X = 24
.const CHARACTER_MAX_X = 24 + 320 - 24   // 320 ($140)
.const CHARACTER_MIN_Y = 50
.const CHARACTER_MAX_Y = 50 + 200 - 21   // 229 ($E5)

// Direccion actual (si no hay ninguna, se mantiene mirando a la izquierda).
lda main_character_status_animation
bne !direction_ready+
lda #ANIMATION_LEFT
!direction_ready:
tax

// Si no hay entrada de movimiento, el personaje queda quieto en frame 1.
lda main_character_status_movement
bne !character_moving+

  lda #$00
  sta main_character_move_tick
  sta main_character_anim_tick
  sta main_character_anim_frame
  stx main_character_anim_direction
  jmp !render_character+

!character_moving:
// Si cambia la direccion, reiniciar la animacion desde el frame 1.
cpx main_character_anim_direction
beq !same_direction+
  stx main_character_anim_direction
  lda #$00
  sta main_character_anim_tick
  sta main_character_anim_frame
!same_direction:

// Avance de 1 pixel cada 2 actualizaciones.
lda main_character_move_tick
eor #$01
sta main_character_move_tick
bne !skip_movement+

  // --- Izquierda ---
  lda main_character_status_movement
  and #MOVEMENT_LEFT
  beq !check_right+
  lda main_character_status_movement
  and #MOVEMENT_RIGHT
  bne !check_vertical+
  lda main_character_x+1
  bne !move_left+
  lda main_character_x
  cmp #CHARACTER_MIN_X
  bcc !check_vertical+
  beq !check_vertical+
!move_left:
  sec
  lda main_character_x
  sbc #1
  sta main_character_x
  lda main_character_x+1
  sbc #0
  sta main_character_x+1
  jmp !check_vertical+

!check_right:
  lda main_character_status_movement
  and #MOVEMENT_RIGHT
  beq !check_vertical+
  lda main_character_status_movement
  and #MOVEMENT_LEFT
  bne !check_vertical+
  lda main_character_x+1
  cmp #>CHARACTER_MAX_X
  bcc !move_right+
  bne !check_vertical+
  lda main_character_x
  cmp #<CHARACTER_MAX_X
  bcs !check_vertical+
!move_right:
  clc
  lda main_character_x
  adc #1
  sta main_character_x
  lda main_character_x+1
  adc #0
  sta main_character_x+1

!check_vertical:
  // --- Arriba ---
  lda main_character_status_movement
  and #MOVEMENT_UP
  beq !check_down+
  lda main_character_status_movement
  and #MOVEMENT_DOWN
  bne !skip_movement+
  lda main_character_y
  cmp #CHARACTER_MIN_Y
  bcc !skip_movement+
  beq !skip_movement+
  dec main_character_y
  jmp !skip_movement+

!check_down:
  // --- Abajo ---
  lda main_character_status_movement
  and #MOVEMENT_DOWN
  beq !skip_movement+
  lda main_character_status_movement
  and #MOVEMENT_UP
  bne !skip_movement+
  lda main_character_y
  cmp #CHARACTER_MAX_Y
  bcs !skip_movement+
  inc main_character_y

!skip_movement:
  // Avance de la animacion cada 8 actualizaciones.
  lda main_character_anim_tick
  cmp #8
  bne !no_frame_toggle+
  lda #$00
  sta main_character_anim_tick
  lda main_character_anim_frame
  eor #$01
  sta main_character_anim_frame
!no_frame_toggle:
  inc main_character_anim_tick

!render_character:
// X conserva la direccion actual (1..4).
txa
sec
sbc #1
asl
clc
adc main_character_anim_frame
tax

// Puntero multicolor (sprite 1 / impar) y monocromo (sprite 0 / par = +1).
lda animation_sprite_pointers,x
sta SPRITE_1_POINTER
clc
adc #1
sta SPRITE_0_POINTER

// Posicion X/Y de ambos sprites.
lda main_character_x
sta SPRITE_0_X
sta SPRITE_1_X

lda main_character_y
sta SPRITE_0_Y
sta SPRITE_1_Y

// Bit 9 de X (MSB) para sprites 0 y 1 (bits 0 y 1 de $D010).
lda main_character_x+1
and #$01
beq !clear_x_msb+
lda #%00000011
jmp !store_x_msb+
!clear_x_msb:
lda #$00
!store_x_msb:
sta VIC_SPRITE_X_MSB_D010
