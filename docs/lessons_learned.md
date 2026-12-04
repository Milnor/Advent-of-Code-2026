# Lessons Learned

I'm making so many interesting errors, instead of enumerating 1..500, let's
group them by topic first.

## Assembly Instuctions

1. The `enter` instruction (`C8` plus its operands) is very slow, so avoid it
unless you absolutely must minimize size of the program on disk. Just use the
usual prologue `push rbp; mov rbp, rsp; ...`.

## Compiling/Assembling/Linking

1. Since `as` is a constituent component of `gcc`, I expected it to include a
C runtime in the final executable. Nope! If you build the executable with `as`
and `ld`, then it's on you to bootstrap the runtime environment; `argc` and
`argv` will *not* be sitting in `rdi` and `rsi`. So, building by invoking `gcc`
is easier.

## Interfacing with C

1. While calling a syscall -- e.g. `stat` or its glibc wrapper -- from assembly
is not particularly onerous, setting up a `struct stat` seemed daunting, so I
cheated and started writing a harness to parse challenge data in C.

## GDB

1. After breaking on a particular function, `fin` will continue execution up
until the function exits.

2. An LLM helping me debug why I smashed my own stack. The crash happened in a
(presumably correct) C function because the stack pointer I passed it was mis-
calculated:

    ```gdb
    (gdb) info frame
    Stack level 0, frame at 0x7fffffffd670:
     rip = 0x5555555551bd in read_integers (src/harness.c:16); saved rip = 0x555555555308
     called by frame at 0x7fffffffd680
     source language c.
     Arglist at 0x7fffffffd660, args: p_path=0x55555555601c "sample/day01.txt", p_count=0x7fffffffd66c
     Locals at 0x7fffffffd660, Previous frame's sp is 0x7fffffffd670
     Saved registers:
      rbp at 0x7fffffffd660, rip at 0x7fffffffd668
    (gdb) watch *(void**)0x7fffffffd668
    Hardware watchpoint 2: *(void**)0x7fffffffd668
    (gdb) c
    Continuing.

    Hardware watchpoint 2: *(void**)0x7fffffffd668

    Old value = (void *) 0x555555555308 <main+49>
    New value = (void *) 0x1555555308
    read_integers (p_path=0x55555555601c "sample/day01.txt", p_count=0x7fffffffd66c) at src/harness.c:63
    63          return p_data;
    (gdb) quit
    ```
