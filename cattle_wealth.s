.data
prompt: .asciz "Enter number of cattle: "
not_enough: .asciz "Not enough for bohali\n"
small_herd: .asciz "Small herd\n"
wealthy: .asciz "Wealthy cattle owner\n"

.text
.globl _start
_start:
    la a0, prompt
    li a7, 4
    ecall

    li a7, 5
    ecall
    mv t0, a0    # number of cattle

    # thresholds: <5 -> not enough; 5-19 -> small herd; >=20 -> wealthy
    li t1, 5
    blt t0, t1, label_not_enough

    li t1, 20
    blt t0, t1, label_small_herd

    # wealthy (>=20)
    la a0, wealthy
    li a7, 4
    ecall
    j finish

label_small_herd:
    la a0, small_herd
    li a7, 4
    ecall
    j finish

label_not_enough:
    la a0, not_enough
    li a7, 4
    ecall

finish:
    li a7, 10
    ecall
