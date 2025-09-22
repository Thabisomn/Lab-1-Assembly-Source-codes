.data
prompt: .asciz "Enter height (n) for Mokorotlo (max 64): "
buffer: .space 65     # buffer for up to 64 '*' plus null
newline: .asciz "\n"

.text
.globl _start
_start:
    la a0, prompt
    li a7, 4
    ecall

    li a7, 5
    ecall
    mv t0, a0       # n

    li t1, 0
    li t2, 64
    bgt t0, t2, too_big

    li t3, 1        # current line = 1

line_loop:
    bgt t3, t0, done    # if current line > n, finish

    # fill buffer with t3 stars
    li t4, 0        # index
fill_loop:
    beq t4, t3, term_buffer
    la t5, buffer
    add t6, t5, t4
    li t7, 42       # ASCII '*'
    sb t7, 0(t6)
    addi t4, t4, 1
    j fill_loop

term_buffer:
    # null terminate
    la t5, buffer
    add t6, t5, t4
    li t7, 0
    sb t7, 0(t6)

    # print buffer
    la a0, buffer
    li a7, 4
    ecall

    # print newline
    la a0, newline
    li a7, 4
    ecall

    addi t3, t3, 1
    j line_loop

too_big:
    la a0, newline
    li a7, 4
    ecall
    la a0, buffer
    li a7, 4
    ecall
    li a7, 10
    ecall

done:
    li a7, 10
    ecall
