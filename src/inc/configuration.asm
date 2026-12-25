/*
    Control de memoria ($01):
    bit 0 = LORAM
    bit 1 = HIRAM
    bit 2 = CHAREN

    En la PLA del C64, HIRAM=0 desactiva tambien la ROM de BASIC
    (modo 29): RAM en $A000-$BFFF y $E000-$FFFF.
    Con CHAREN=1 se mantiene visible el area de I/O en $D000-$DFFF
    (necesaria para acceder a los registros del VIC, CIA, etc.).

    Configuracion usada: DISABLED_BASIC_AND_KERNAL | IO_AREA_VISIBLE
    = %01 | %100 = %101 ($05)
*/
.const DISABLED_BASIC_AND_KERNAL = %01
.const ENABLED_BASIC_AND_KERNAL  = %11

.const CHAR_ROM_VISIBLE = %000
.const IO_AREA_VISIBLE  = %100

/* 
    Memoria disponible: 60kb 
    toda la memoria menos $D000-$DFFF, que son los registros necesarios (4kb)
*/
.const CONFIGURED_MEMORY = DISABLED_BASIC_AND_KERNAL | IO_AREA_VISIBLE
