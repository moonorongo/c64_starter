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

// contador de frames incrementado por la IRQ de raster (tick a 50 Hz en PAL)
.const frame_counter = $FB

// ultimo frame procesado por el bucle principal
.const last_frame = $FC

// byte zero page sin uso, solo para instrucciones de espera (bit = 3 ciclos)
.const dummy_zero_page = $FD
