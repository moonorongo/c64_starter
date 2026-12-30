// ---------------------------------------------------------------------------
// Configuracion inicial de sprites
// ---------------------------------------------------------------------------
// Area visible: 320x200 pixeles. En coordenadas VIC empieza en X=24, Y=50
// y un sprite mide 24x21 pixeles.
.const SPRITE_CENTER_X = 24 + (320 - 24) / 2  // 172 ($AC)
.const SPRITE_CENTER_Y = 50 + (200 - 21) / 2  // 139 ($8B)

// Punteros de sprite: indice = (direccion - BASE_VIC_BANK) / 64.
// En main_character.asm sprite1 es multicolor y sprite2 es monocromo
// (sus datos forman una pareja: sprite2 es el contorno negro de sprite1).
// El sprite 0 tiene prioridad sobre el sprite 1 al superponerse.
// sprite 0: monocromo con los datos de sprite2 (encima).
lda #((sprite2 - BASE_VIC_BANK) / $40)
sta SPRITE_0_POINTER

// sprite 1: multicolor con los datos de sprite1 (debajo).
lda #((sprite1 - BASE_VIC_BANK) / $40)
sta SPRITE_1_POINTER

// Ambos sprites en el centro de la pantalla y en la misma posicion.
lda #SPRITE_CENTER_X
sta SPRITE_0_X
sta SPRITE_1_X

lda #SPRITE_CENTER_Y
sta SPRITE_0_Y
sta SPRITE_1_Y

// Posicion y estado inicial para la rutina de movimiento/animacion.
lda #<SPRITE_CENTER_X
sta main_character_x
lda #>SPRITE_CENTER_X
sta main_character_x+1
lda #SPRITE_CENTER_Y
sta main_character_y

lda #$00
sta main_character_move_tick
sta main_character_anim_tick
sta main_character_anim_frame
sta main_character_anim_direction

// X < 256: limpiar bits MSB. Prioridad 0: ambos delante del fondo y
// el sprite 0 (monocromo) por encima del sprite 1 (multicolor).
lda #$00
sta VIC_SPRITE_X_MSB_D010
sta VIC_SPRITE_PRIORITY_D01B

// Colores compartidos del modo multicolor.
lda #YELLOW
sta VIC_SPRITE_MC1_D025

lda #WHITE
sta VIC_SPRITE_MC2_D026

// Color individual de cada sprite.
lda #BLACK
sta VIC_SPRITE_0_COLOR_D027  // sprite 0 monocromo: negro

lda #BLUE
sta VIC_SPRITE_1_COLOR_D028  // sprite 1 multicolor: blanco

// Solo el sprite 1 usa modo multicolor (bit 1 de $D01C).
lda #%00000010
sta VIC_SPRITE_MULTICOLOR_D01C

// Activar sprites 0 y 1 (bits 0 y 1 de $D015).
lda #%00000011
sta VIC_SPRITE_ENABLE_D015
