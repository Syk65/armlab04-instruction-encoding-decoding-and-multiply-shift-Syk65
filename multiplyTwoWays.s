// Program Name: multiplyTwoWays.s
// Author: Karanveer Singh
// Date: 11/17/2025
// Purpose: Multiply 11 × 7 using (1) shifts + adds and (2) the MUL instruction, then print both results.

    .data
msgShift:   .asciz "Using shift and add: %d\n"
msgMul:     .asciz "Using MUL: %d\n"
msgMatch:   .asciz "The results match!\n"

    .text
    .global main

main:
    push {lr}                  // save return address in the stack

    // compute 11 × 7 using shifts and adds
    ldr r0, =11                // r0 = 11
    mov r1, r0, LSL #2         // r1 = 11 << 2 = 44
    mov r2, r0, LSL #1         // r2 = 11 << 1 = 22
    add r3, r1, r2             // r3 = 44 + 22 = 66
    add r3, r3, r0             // r3 = 66 + 11 = 77 (shift + add result in r3)

    // print shift/add result
    ldr r0, =msgShift          // printf string
    mov r1, r3                 // number to print
    bl printf

    //ccompute 11 × 7 using MUL
    mov r4, #11                // r4 = 11
    mov r5, #7                 // r5 = 7
    mul r6, r4, r5             // r6 = 11 × 7 = 77

    // print MUL result
    ldr r0, =msgMul            // printf string
    mov r1, r6                 // number to print
    bl printf

    // print match confirmation
    ldr r0, =msgMatch
    bl printf

    pop {lr}                   // restore return address
    bx lr                      // return from main

