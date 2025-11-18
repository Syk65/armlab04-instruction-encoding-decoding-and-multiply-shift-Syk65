// Program Name: mlaExample.s
// Author: Karanveer Singh
// Date: 11/17/2025
// Purpose: Ask the user for a, b, and c. Compute result = a * b + c using the MLA instruction.

    .data
prompt:     .asciz "Enter a, b, and c:\n"
fmtRead:    .asciz "%d %d %d"
fmtPrint:   .asciz "MLA result: %d\n"

    .bss
    .align 4
varA:   .skip 4
varB:   .skip 4
varC:   .skip 4

    .text
    .global main

main:
    push {lr}                   // save return address

    // print the prompt
    ldr r0, =prompt
    bl printf

    // read a, b, c from user
    ldr r0, =fmtRead            // scanf format
    ldr r1, =varA               // store a
    ldr r2, =varB               // store b
    ldr r3, =varC               // store c
    bl scanf

    // load a, b, c into registers
    ldr r1, =varA               // r1 = &varA
    ldr r1, [r1]                // r1 = a

    ldr r2, =varB               // r2 = &varB
    ldr r2, [r2]                // r2 = b

    ldr r3, =varC               // r3 = &varC
    ldr r3, [r3]                // r3 = c

    // compute a * b + c using MLA
    // MLA Rd, Rm, Rs, Rn
    // Rd = Rm * Rs + Rn
    mla r4, r1, r2, r3          // r4 = a*b + c

    // print the result
    ldr r0, =fmtPrint           // printf format
    mov r1, r4                  // value to print
    bl printf

    pop {lr}                    // restore return address
    bx lr                       // return from main

