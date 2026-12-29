#importonce
// variable de estado del personaje principal
.const main_character_status_movement = $04
.const main_character_status_animation = $05

// contador de frames incrementado por la IRQ de raster (tick a 50 Hz en PAL)
.const frame_counter = $FB

// ultimo frame procesado por el bucle principal
.const last_frame = $FC

// byte zero page sin uso, solo para instrucciones de espera (bit = 3 ciclos)
.const dummy_zero_page = $FD
