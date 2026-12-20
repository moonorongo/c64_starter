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

// Selecciona el banco 0 de VIC ($0000-$3FFF) mediante CIA2 $DD00.
.macro select_vic_bank_0() {
  lda CIA2_PORT_A_DD00
  and #%11111100
  ora #%00000011
  sta CIA2_PORT_A_DD00
}
