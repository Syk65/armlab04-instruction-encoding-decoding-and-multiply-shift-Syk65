// Program Name: addWithShift.s
// Author: Karanveer Singh
// Date: 11/17/2025
// Purpose: Read x and y from the user and compute result = x + (y << 2) using ADD with a shifted Operand2.

    .data
prompt:     .asciz "Enter x and y:\n"
fmtRead:    .asciz "%d %d"
fmtPrint:   .asciz "Result: %d\n"

    .bss
    .align 4
varX:   .skip 4
varY:   .skip 4

    .text
    .global main

main:
    push {lr}                   // save return address

    // print prompt for user
    ldr r0, =prompt
    bl printf

    // read x and y
    ldr r0, =fmtRead
    ldr r1, =varX               // store x
    ldr r2, =varY               // store y
    bl scanf

    // load x into r1
    ldr r1, =varX
    ldr r1, [r1]

    // load y into r2
    ldr r2, =varY
    ldr r2, [r2]

    // compute x + (y << 2)
    // ADD Rd, Rn, Rm, LSL #2
    add r3, r1, r2, LSL #2      // r3 = x + (y * 4)

    // print result
    ldr r0, =fmtPrint
    mov r1, r3
    bl printf

    pop {lr}                    // restore return address
    bx lr                       // return from main

