

.macro set_text_mode() {
  /*
    $D011:
    bit 7: MSB del raster
    bit 6: ECM
    bit 5: BMM
    bit 4: DEN (display enable)
    bit 3: RSEL (1 = 25 filas)
    bits 0-2: YSCROLL

    %00011011 = modo texto, 25 filas, scroll 3, display activado.
  */
  lda #%00011011
  sta VIC_CTRL1_D011
}

// Inicializa el modo bitmap multicolor (160x200, 4 colores por celda) en banco 1:
//   Bitmap: $4000-$5FFF | Screen RAM: $6000-$63E7 | Sprites: $6400-$7FFF
// Nota: para hires bitmap (320x200, 2 colores por celda) usar MCM=0 en $D016 (%00001000).
.macro set_hires_mode() {
  /*
    $D011:
    bit 7: MSB del raster
    bit 6: ECM
    bit 5: BMM (1 = modo bitmap)
    bit 4: DEN (display enable)
    bit 3: RSEL (1 = 25 filas)
    bits 0-2: YSCROLL

    %00111011 = modo bitmap, 25 filas, scroll 3, display activado.
  */
  lda #%00111011
  sta VIC_CTRL1_D011

  /*
    $D016:
    bits 0-2: XSCROLL
    bit 3: CSEL (1 = 40 columnas)
    bit 4: MCM (0 = hires, 1 = multicolor)

    %00011000 = 40 columnas, XSCROLL=0, multicolor bitmap.
  */
  lda #%00011000
  sta VIC_CTRL2_D016

  /*
    $D018:
    bits 7-4: base de la video matrix (bloques de 1 KB dentro del banco)
    bit 3: base del bitmap (0 = offset $0000, 1 = offset $2000)
    bits 1-2: base de caracteres (ignorados en modo bitmap)

    %10000000 = pantalla en $6000 (offset $2000) y bitmap en $4000 (offset $0000).
  */
  lda #%10000000
  sta VIC_MEMORY_D018
}

// Cambia la linea de comparacion del raster sin tocar el modo/scroll de $D011.
.macro set_raster_line(line) {
  .var lo_byte = <line
  .var hi_byte = >line

  lda #lo_byte
  sta VIC_RASTER_D012

  // Preserva bits 0-6 de $D011 y solo actualiza el bit 7 (MSB del raster)
  lda VIC_CTRL1_D011
  .if (hi_byte != 0) {
    ora #%10000000
  } else {
    and #%01111111
  }
  sta VIC_CTRL1_D011
}

// Habilita solo la interrupcion de raster del VIC.
.macro enable_raster_irq() {
  /*
    $D01A Interrupt control register. Bits:
    Bit #0: 1 = Raster interrupt enabled.
    Bit #1: 1 = Sprite-background collision interrupt enabled.
    Bit #2: 1 = Sprite-sprite collision interrupt enabled.
    Bit #3: 1 = Light pen interrupt enabled.
  */
  lda #$01
  sta VIC_IRQ_ENABLE_D01A
}

// Selecciona el banco 1 de VIC ($4000-$7FFF) mediante CIA2 $DD00.
// Bits 0-1 de $DD00: %11 = banco 0, %10 = banco 1, %01 = banco 2, %00 = banco 3.

/* 
  Grafico ASCII de memoria (C64, configuracion actual)
  $01 = $35: BASIC y KERNAL fuera -> RAM en $A000-$BFFF y $E000-$FFFF.
             CHAREN=1 -> I/O visible en $D000-$DFFF.
  VIC-II: banco 1 ($4000-$7FFF); registros siempre en $D000-$D3FF.

  $FFFF +--------------------------------------+ -------------------
        | $E000-$FFFF  RAM 8 KB                | KERNAL desactivada
  $E000 +--------------------------------------+
        | $D000-$DFFF  I/O 4 KB (registros)    | no es RAM general
        |   $D000-$D3FF  VIC-II (registros)    |
        |   $D400-$D7FF  SID                   |
        |   $D800-$DBFF  Color RAM             |
        |   $DC00-$DCFF  CIA1                  |
        |   $DD00-$DDFF  CIA2 (banco VIC)      |
        |   $DE00-$DFFF  Expansion             |
  $D000 +--------------------------------------+
        | $C000-$CFFF  RAM 4 KB                |
  $C000 +--------------------------------------+
        | $A000-$BFFF  RAM 8 KB                | BASIC desactivada
  $A000 +--------------------------------------+
        | $8000-$9FFF  RAM 8 KB                |
  $8000 +--------------------------------------+ ===================
        | $4000-$7FFF  RAM 16 KB = VIC bank 1  | zona usada por VIC-II
        |   $4400-$47E7  pantalla (1000 B)     | (RAM accesible por
        |   $47F8-$47FF  punteros de sprites   |  CPU y por VIC)
  $4000 +--------------------------------------+ ===================
        | $0000-$3FFF  RAM 16 KB               |
        |   $0000-$00FF  Zero Page             |
        |   $0100-$01FF  Stack                 |
        |   $0200-$3FFF  programa y datos      |
  $0000 +--------------------------------------+ -------------------

  Resumen CPU: 64 KB direccionables = 60 KB RAM visible + 4 KB I/O.
  La RAM bajo $D000-$DFFF existe, pero queda oculta mientras I/O este activo.
  RAM visible: $0000-$3FFF (16 KB) + $4000-$7FFF (16 KB VIC bank 1)
               + $8000-$9FFF (8 KB) + $A000-$BFFF (8 KB)
               + $C000-$CFFF (4 KB) + $E000-$FFFF (8 KB) = 60 KB.


  Mapa de memoria en Banco 1 ($4000–$7FFF)

  Dirección       Tamaño          Uso Notas de hardware
  $4000 – $5FFF   8.000 bytes     Bitmap  Offset $0000 del banco ($D018 bit 3 = 0).
  $6000 – $63E7   1.000 bytes     Screen RAM (colores de celda)   Offset $2000 del banco ($D018 bits 7–4 = 8).
  $63F8 – $63FF   8 bytes         Punteros de Sprites (0 a 7) Últimos 8 bytes de la Screen RAM.
  $6400 – $7FFF   7.168 bytes     Datos de Sprites    Bloques de 64 bytes ($40). Índices válidos: 144 ($90) a 255 ($FF).               
*/
.macro select_vic_bank_1() {
  lda CIA2_PORT_A_DD00
  and #%11111100
  ora #%00000010
  sta CIA2_PORT_A_DD00
}
