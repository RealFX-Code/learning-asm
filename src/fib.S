.section .text
    .global main

print_x17:
    // Push our function onto the stack
    stp fp, lr, [sp, #-0x10]!
    mov fp, sp

    adr x0, print_str
    mov x1, x17
    bl printf

    // Pop our function from the stack
    ldp fp, lr, [sp], #0x10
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

    mov x15, #0
    mov x16, #1
    mov x17, #0

fib_loop:
    add x17, x15, x16
    bl print_x17
    mov x15, x16
    mov x16, x17
    cmp x17, #0x1000
    bgt done
    mov x17, #0
    b fib_loop
done:   nop


    // Loads pair FP and LR from SP, 0x10 apart from eachother, essentially restoring the frame & stack pointer from before our function ran..
    ldp fp, lr, [sp], #0x10
    ret

print_str:
    .asciz "%i\n"
