.intel_syntax noprefix

.extern printf

.global main

.section .rodata

usage_str:
.asciz "Usage: %s <day> [-s]\n"

.section .text

main:
    mov r12, rdi    # Save argc and argv in
    mov r13, rsi    #  callee-save registers

    lea rdi, [rip + usage_str]
    mov rsi, [r13]
    xor eax, eax    # No vector register arguments
    call printf@plt

    xor eax, eax
    ret
