// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function
insert:
    sub sp, sp, #48
    stp x19, x20, [sp]
    stp x21, x22, [sp, #16]
    str x30, [sp, #32]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, x3

    mov x2, x22
    bl find_position
    mov x9, x0
    cmp x9, x20
    b.hs .Linsert_check_capacity
    ldr x10, [x19, x9, lsl #3]
    cmp x10, x22
    b.eq .Linsert_duplicate

.Linsert_check_capacity:
    cmp x20, x21
    b.hs .Linsert_full
    mov x0, x19
    mov x1, x9
    mov x2, x20
    str x9, [sp, #40]
    bl shift_right
    ldr x9, [sp, #40]
    str x22, [x19, x9, lsl #3]
    add x0, x20, #1
    b .Linsert_return

.Linsert_duplicate:
    mov x0, #-1
    b .Linsert_return
.Linsert_full:
    mov x0, #-2
.Linsert_return:
    ldr x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp]
    add sp, sp, #48
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits
