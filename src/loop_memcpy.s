.section .data
source:
    .space 32
destination:
    .space 32

.section .text
.globl _start
_start:
    nop //For possible GDB Registers Unavailable Bug

    // x1 = Source address
    // x2 = Dest. Address
    // w6 = Size to copy

    ldr x1, =source
    ldr x2, =destination
    mov w3, #29

loop:
    ldrb w4, [x1], #1
    strb w4, [x2], #1
    sub w3, w3, #1
    cmp w3, 0
    bgt loop

    // Now we're hopefully done!
hang:
    b hang
