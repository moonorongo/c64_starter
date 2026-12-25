    ldx #LIGHT_BLUE
    stx VIC_BACKGROUND_D021

    sei
    disable_cia_interrupts()
    memory_configuration()

    // Banco 1 de VIC y modo bitmap multicolor
    select_vic_bank_1()
    set_hires_mode()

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