// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function
delete:
    sub sp, sp, #32
    stp x19, x20, [sp]
    str x21, [sp, #16]
    str x30, [sp, #24]
    mov x19, x0
    mov x20, x1
    mov x21, x2

    bl find_position
    cmp x0, x20
    b.hs .Ldelete_missing
    ldr x9, [x19, x0, lsl #3]
    cmp x9, x21
    b.ne .Ldelete_missing
    mov x1, x0
    add x1, x1, #1
    mov x0, x19
    mov x2, x20
    bl shift_left
    sub x0, x20, #1
    b .Ldelete_return

.Ldelete_missing:
    mov x0, #-1
.Ldelete_return:
    ldr x30, [sp, #24]
    ldr x21, [sp, #16]
    ldp x19, x20, [sp]
    add sp, sp, #32
    ret
.size delete, .-delete
.section .note.GNU-stack,"",@progbits
