#include "msp430.h"

/*
 * MSP430 Boilerplate startup for GCC toolchain
 * Places reset vector and a simple vector table entry using sections
 */
        .text
        .global _start
        .global main

/* Reset handler: minimal setup then call main */
_start:
        /* Optional: initialize registers or stack here if needed */
        mov.w   #__stack, SP                     ;init stack pointer
        mov.w   #WDTPW|WDTHOLD, &WDTCTL       ;stop watchdog timer
        call    #main        ; jump to main (GCC/assembler call encoding)
        jmp     _hang        ; if main returns, hang

_hang:
        jmp     _hang



/* Interrupt vectors: put pointers into small sections the linker places at
   the end of flash (see msp430g2553.ld). Use .sect so these words end up in
   the exact sections the linker script expects. */
        .sect "RESETVEC"
        .short _start       /* Reset vector -> address of _start (2 bytes) */

        .sect ".vectors"
        .short 0            /* empty other vector (placeholder) */
