#importonce 

// Los registros del VIC siempre estan mapeados en $D000-$D3FF (area de I/O),
// independientemente del banco de memoria seleccionado.
.const BASE_VIC = $d000
// Base en CPU del banco 1 de VIC ($4000-$7FFF).
.const BASE_VIC_BANK = $4000
// Layout de memoria para set_hires_mode().
.const VIC_BITMAP_BASE = BASE_VIC_BANK + $0000  // $4000-$5FFF (8000 bytes)
.const VIC_SCREEN_BASE = BASE_VIC_BANK + $2000  // $6000-$63E7 (1000 bytes)


// VIC REGISTERS
// Los sprite pointers son los ultimos 8 bytes de la screen RAM ($63F8-$63FF).
.const SPRITE_0_POINTER = VIC_SCREEN_BASE + $03F8
.const SPRITE_1_POINTER = VIC_SCREEN_BASE + $03F9
.const SPRITE_2_POINTER = VIC_SCREEN_BASE + $03FA
.const SPRITE_3_POINTER = VIC_SCREEN_BASE + $03FB
.const SPRITE_4_POINTER = VIC_SCREEN_BASE + $03FC
.const SPRITE_5_POINTER = VIC_SCREEN_BASE + $03FD
.const SPRITE_6_POINTER = VIC_SCREEN_BASE + $03FE
.const SPRITE_7_POINTER = VIC_SCREEN_BASE + $03FF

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
.const VIC_CTRL2_D016 = BASE_VIC + $16        // bits 0-2: XSCROLL, bit 3: CSEL, bit 4: MCM
.const VIC_MEMORY_D018 = BASE_VIC + $18       // base de video matrix y bitmap/char
.const VIC_IRQ_STATUS_D019 = BASE_VIC + $19   // flags de IRQ del VIC (write 1 para limpiar)
.const VIC_IRQ_ENABLE_D01A = BASE_VIC + $1A   // mascara de IRQs del VIC
.const VIC_BACKGROUND_D021 = BASE_VIC + $21
.const VIC_BACKGROUND_D020 = BASE_VIC + $20

// VIC sprite registers
.const VIC_SPRITE_X_MSB_D010 = BASE_VIC + $10
.const VIC_SPRITE_ENABLE_D015 = BASE_VIC + $15
.const VIC_SPRITE_PRIORITY_D01B = BASE_VIC + $1B
.const VIC_SPRITE_MULTICOLOR_D01C = BASE_VIC + $1C
.const VIC_SPRITE_MC1_D025 = BASE_VIC + $25
.const VIC_SPRITE_MC2_D026 = BASE_VIC + $26
.const VIC_SPRITE_0_COLOR_D027 = BASE_VIC + $27
.const VIC_SPRITE_1_COLOR_D028 = BASE_VIC + $28

// INPUT
.const JOYSTICK_2 = $DC00
.const JOYSTICK_1 = $DC01

// CIA1: puertos y registros de direccion (matriz de teclado)
.const CIA1_PORT_A_DC00 = $DC00
.const CIA1_PORT_B_DC01 = $DC01
.const CIA1_DDR_A_DC02 = $DC02
.const CIA1_DDR_B_DC03 = $DC03

// CIA2 port A: bits 0-1 seleccionan el banco VIC
// (%11 = banco 0, %10 = banco 1, %01 = banco 2, %00 = banco 3)
.const CIA2_PORT_A_DD00 = $DD00
