.section .data
data_pointer:
.long 1

.section .text
.globl _start
_start:
    nop //For possible GDB Registers Unavailable Bug
    // Get address pf data_pointer into x12
    adr x12, data_pointer
    // Load what x12 is pointing to into w6
    ldr w6, [x12]

    // Compare w6 and 0
    cmp w6, #0
    // If w6 is less than 0, skip the multiplication
    blt skip
    // Move #13 into w1
    mov w1, #13
    // Multiply w6 by w1
    mul w6, w6, w1
skip:
    str w6, [x12, #0x4]!
