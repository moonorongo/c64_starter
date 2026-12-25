// BUILD AND RUN = CTRL F5
// C64 DEBUGGEER = F5

#import "inc/constants.asm" 
#import "inc/pointers.asm" 
#import "inc/configuration.asm" 

// Linea de raster para el tick de frame: primera linea del borde inferior
// en PAL (la zona visible termina en la linea 250). 50 Hz.
.const FRAME_INTERRUPT_LINE = 251

BasicUpstart2(main)

main:
  sei

  disable_cia_interrupts()
  memory_configuration()

  // Banco 1 de VIC y modo texto por defecto
  select_vic_bank_1()
  set_text_mode()

  // Tick de frame en vblank
  set_raster_line(FRAME_INTERRUPT_LINE)

  set_irq_vector(intcode)
  set_nmi_vector(nmi_handler)

  // Estado inicial del game loop
  lda #0
  sta frame_counter
  sta last_frame

  // Limpiar cualquier flag pendiente del VIC antes de habilitar IRQs
  lda #$01
  sta VIC_IRQ_STATUS_D019

  enable_raster_irq()

  cli


// Bucle principal: la IRQ solo marca el tick de frame.
// La logica del juego corre aqui, con las interrupciones activas.
main_loop:
  // codigo desincronizado con el raster
  // Debug visual opcional: descomenta para ver el tick cambiando el borde
  inc VIC_BACKGROUND_D020


  lda frame_counter
  cmp last_frame
  beq main_loop
  sta last_frame

  // codigo sincronizado con el raster
  jsr read_input
  jsr update_game
  jsr update_sprites
  jsr play_music

  jmp main_loop


// Interrupt code for FRAME_INTERRUPT_LINE
// Handler minimo: acknowledge + tick de frame.
// Si necesitas cambios VIC criticos de timing, hazlos aqui
// justo despues del acknowledge.
intcode:
  store_status_registers()

  // Acknowledge selectivo y portable (write 1 al bit 0)
  lda #$01
  sta VIC_IRQ_STATUS_D019

  inc frame_counter

  // Debug visual opcional: descomenta para ver el tick cambiando el fondo
  inc VIC_BACKGROUND_D021

  restore_status_registers()
  rti


// NMI seguro: la KERNAL esta desactivada, asi que su handler ya no existe.
// RESTORE / NMI no hara nada.
nmi_handler:
  rti


// ---------------------------------------------------------------------------
// Stubs de la logica del juego (un tick por frame, 50 Hz en PAL)
// ---------------------------------------------------------------------------

read_input:
  rts

update_game:
  rts

update_sprites:
  rts

play_music:
  rts

// HASTA ACA TENEMOS 16 KB PARA COMPLETAR

* = $6400 "SPRITE DATA"


#import "sprites/main_character.asm" 


// includes
#import "inc/macros/config.asm" 
#import "inc/macros/vic.asm" 
#import "inc/macros/interrupts.asm" 

