.section .text
    .globl main

main:
//Prologue
    stp fp, lr, [sp, #-0x10]!
    mov fp, sp

//Print the String
    adr x0, string_ptr
    bl printf

//Return back 0 (success, exit program)
    mov w0, #0

//Epilogue
    ldp fp, lr, [sp], #0x10
    ret

//Directive for our string
string_ptr:
    .asciz "Hello World!\n"
