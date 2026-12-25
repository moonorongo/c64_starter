#importonce 

// Los registros del VIC siempre estan mapeados en $D000-$D3FF (area de I/O),
// independientemente del banco de memoria seleccionado.
.const BASE_VIC = $d000
// Base en CPU del banco 1 de VIC ($4000-$7FFF).
.const BASE_VIC_BANK = $4000


// VIC REGISTERS
.const SPRITE_0_POINTER = BASE_VIC_BANK + $07F8
.const SPRITE_1_POINTER = BASE_VIC_BANK + $07F9
.const SPRITE_2_POINTER = BASE_VIC_BANK + $07FA
.const SPRITE_3_POINTER = BASE_VIC_BANK + $07FB
.const SPRITE_4_POINTER = BASE_VIC_BANK + $07FC
.const SPRITE_5_POINTER = BASE_VIC_BANK + $07FD
.const SPRITE_6_POINTER = BASE_VIC_BANK + $07FE
.const SPRITE_7_POINTER = BASE_VIC_BANK + $07FF

.const SPRITE_0_X = BASE_VIC
.const SPRITE_0_Y = BASE_VIC + 1

.const SPRITE_1_X = BASE_VIC + 2
.const SPRITE_1_Y = BASE_VIC + 3

.const SPRITE_2_X = BASE_VIC + 4
.const SPRITE_2_Y = BASE_VIC + 5

.const SPRITE_3_X = BASE_VIC + 6
.const SPRITE_3_Y = BASE_VIC + 7

.const SPRITE_4_X = BASE_VIC + 8
.const SPRITE_4_Y = BASE_VIC + 9

.const SPRITE_5_X = BASE_VIC + 10
.const SPRITE_5_Y = BASE_VIC + 11

.const SPRITE_6_X = BASE_VIC + 12
.const SPRITE_6_Y = BASE_VIC + 13

.const SPRITE_7_X = BASE_VIC + 14
.const SPRITE_7_Y = BASE_VIC + 15

// VIC control registers
.const VIC_CTRL1_D011 = BASE_VIC + $11        // bits 0-6: modo/scroll, bit 7: MSB del raster
.const VIC_RASTER_D012 = BASE_VIC + $12       // linea de raster para la comparacion
.const VIC_IRQ_STATUS_D019 = BASE_VIC + $19   // flags de IRQ del VIC (write 1 para limpiar)
.const VIC_IRQ_ENABLE_D01A = BASE_VIC + $1A   // mascara de IRQs del VIC
.const VIC_BORDER_D020 = BASE_VIC + $20
.const VIC_BACKGROUND_D021 = BASE_VIC + $21
.const VIC_BACKGROUND_D020 = BASE_VIC + $20


// INPUT
.const JOYSTICK_2 = $DC00
.const JOYSTICK_1 = $DC01 

// CIA2 port A: bits 0-1 seleccionan el banco VIC
// (%11 = banco 0, %10 = banco 1, %01 = banco 2, %00 = banco 3)
.const CIA2_PORT_A_DD00 = $DD00
