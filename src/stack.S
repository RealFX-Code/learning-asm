.section .text
    .global main

print_x17:
    // Push our function onto the stack
    stp fp, lr, [sp, #-0x10]!
    mov fp, sp

    adr x0, print_x17_str
    mov x1, x17
    bl printf

    // Pop our function from the stack
    ldp fp, lr, [sp], #0x10
    ret

my_func:
    // AS FAR AS I KNOW: Smaller functions that don't call any other functions don't neccesarily need it's own stack frame.
    add x17, x17, #0xfff
    ret

main:
    // Using C all this stack stuff is handled automagically.
    // All we need to do (when dealing with raw executables) to set up for C is to set a location for the stack pointer.
    // Even then it's possible to have the entrypoint in C to let the compiler decide (or your linker script).

    // Push our function onto the stack
    // STORE PAIR fp, and lr, into sp + -0x10
    //      Stores FP into sp - 0x10
    //      AND Stores FP into sp - 0x20,
    //      Then increments sp by -0x20, so sp now points to an empty point in memory, our new stack frame.
    // Then move that stack pointer location into our frame pointer.
    stp fp, lr, [sp, #-0x10]!
    mov fp, sp

    mov x15, #8
    mov x16, #0xff8
    mov x17, #0
    bl print_x17
    add x17, x15, x16

    bl print_x17
    bl my_func
    bl print_x17

    mov w0, #0

    // Loads pair FP and LR from SP, 0x10 apart from eachother, essentially restoring the frame & stack pointer from before our function ran..
    ldp fp, lr, [sp], #0x10
    ret

print_x17_str:
    .asciz "x17 = 0x%llx\n"
