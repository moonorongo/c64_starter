#importonce
// variables de estado del personaje principal
.const main_character_status_movement = $04
.const main_character_status_animation = $05
.const main_character_status_punch = $06
.const main_character_status_jump = $07

// Estado de las teclas de movimiento en el frame anterior (para detectar
// pulsaciones nuevas y actualizar la animacion)
.const input_previous_movement = $08

// Ultimo valor leido de las columnas del teclado en el frame actual
.const input_row_state = $09

// Posicion actual del personaje principal en coordenadas VIC.
// X es de 16 bits ($0A-$0B); su bit 8 es el MSB de X de los sprites.
.const main_character_x = $0A
.const main_character_y = $0C

// Contadores y estado de animacion del personaje principal
.const main_character_move_tick = $0D
.const main_character_anim_tick = $0E
.const main_character_anim_frame = $0F
.const main_character_anim_direction = $10

// contador de frames incrementado por la IRQ de raster (tick a 50 Hz en PAL)
.const frame_counter = $FB

// ultimo frame procesado por el bucle principal
.const last_frame = $FC

// byte zero page sin uso, solo para instrucciones de espera (bit = 3 ciclos)
.const dummy_zero_page = $FD
