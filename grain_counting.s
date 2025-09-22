.data
prompt: .asciz "Enter quantity of grains (in litres): "
makokopo_msg: .asciz "Makokopo (20L units): "
remainder_msg: .asciz "Remaining litres: "
newline: .asciz "\n"

.text
.globl _start
_start:
    la a0, prompt
    li a7, 4
    ecall

    li a7, 5      # read int
    ecall
    mv t0, a0     # input litres

    li t1, 20
    div t2, t0, t1   # t2 = t0 / 20
    rem t3, t0, t1   # t3 = t0 % 20

    la a0, makokopo_msg
    li a7, 4
    ecall

    mv a0, t2
    li a7, 1
    ecall

    la a0, newline
    li a7, 4
    ecall

    la a0, remainder_msg
    li a7, 4
    ecall

    mv a0, t3
    li a7, 1
    ecall

    la a0, newline
    li a7, 4
    ecall

    li a7, 10
    ecall
