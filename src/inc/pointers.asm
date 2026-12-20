#importonce

// usado para indicar que ocurrio una interrupcion de pantalla
.const loop_flag = $02

// contador global generico, util para disparar eventos cada n veces
.const global_counter = $03

// status_flag
.const status_flag = $04

// contador de frames incrementado por la IRQ de raster (tick a 50 Hz en PAL)
.const frame_counter = $FB

// ultimo frame procesado por el bucle principal
.const last_frame = $FC

// byte zero page sin uso, solo para instrucciones de espera (bit = 3 ciclos)
.const dummy_zero_page = $FD
