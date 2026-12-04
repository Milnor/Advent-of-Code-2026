.intel_syntax noprefix

# C standard library
.extern printf

# internal helpers
.extern read_integers

# Constants
.set MIN_ARGS, 2    # argv[0-1] <day>
.set MAX_ARGS, 3    # argv[0-2] <day> -s

.global main

.section .rodata

usage_str:
.asciz "Usage: %s <day> [-s]\n"
sample1:
.asciz "sample/day01.txt"

.section .text

main:
    endbr64         # Pretend I'm a compiler with -fcf-protection
    push rbp
    mov rbp, rsp
    sub rsp, 16     # Storage for uint32_t with padding for stack alignment
    mov r12, rdi    # Save argc and argv in
    mov r13, rsi    #  callee-save registers
    xor r14, r14    # Store return code 0

    cmp r12, MIN_ARGS
    jl .Lnum_args
    cmp r12, MAX_ARGS
    jg .Lnum_args 

.Lload_data:
    lea rdi, [rip + sample1]
    lea rsi, [rbp - 8] 
    call read_integers
    jmp .Lepilog

.Lnum_args:          # .L tell GAS the label is local; omit from .symtab

    lea rdi, [rip + usage_str]
    mov rsi, [r13]
    xor eax, eax    # No vector register arguments
    call printf@plt
    inc r14

.Lepilog:
    mov rax, r14
    leave
    ret
