// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function
main:
    sub sp, sp, #16
    str x30, [sp]

    ldr x0, =demo_array
    ldr x1, =demo_length
    ldr x1, [x1]
    ldr x2, =demo_capacity
    ldr x2, [x2]
    mov x3, #5
    bl insert
    ldr x9, =demo_length
    str x0, [x9]

    ldr x0, =demo_array
    ldr x1, =demo_length
    ldr x1, [x1]
    mov x2, #0
    bl delete
    ldr x9, =demo_length
    str x0, [x9]

    mov x0, #0
    ldr x30, [sp]
    add sp, sp, #16
    ret
.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8
