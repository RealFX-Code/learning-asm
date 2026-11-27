.section .text
.globl _start
_start:
    nop //For possible GDB Registers Unavailable Bug

    // Load the end value into x12
    mov x12, #0x20

    // Clear x0
    mov x0, #0
loop:
    // Increment x0
    add x0, x0, #0x1
    // Compare x0 and x12
    cmp x0, x12
    // if x0 and x12 aren't equal,
    // jump back to loop.
    bne loop

    // Clear x0,
    // Then start over.
    mov x0, #0
    b loop

