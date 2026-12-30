// Punteros de sprite multicolor indexados por:
//   (direccion - 1) * 2 + frame
// Orden de direcciones: izquierda, derecha, arriba, abajo.
animation_sprite_pointers:
  .byte ((sprite1  - BASE_VIC_BANK) / $40) // izquierda frame 1
  .byte ((sprite3  - BASE_VIC_BANK) / $40) // izquierda frame 2
  .byte ((sprite5  - BASE_VIC_BANK) / $40) // derecha frame 1
  .byte ((sprite7  - BASE_VIC_BANK) / $40) // derecha frame 2
  .byte ((sprite13 - BASE_VIC_BANK) / $40) // arriba frame 1
  .byte ((sprite15 - BASE_VIC_BANK) / $40) // arriba frame 2
  .byte ((sprite9  - BASE_VIC_BANK) / $40) // abajo frame 1
  .byte ((sprite11 - BASE_VIC_BANK) / $40) // abajo frame 2