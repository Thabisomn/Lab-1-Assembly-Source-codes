.data
prompt: .asciz "Enter a number 1-7: "
err: .asciz "Error: enter a number between 1 and 7\n"

day1: .asciz "Sontaha\n"
day2: .asciz "Mantaha\n"
day3: .asciz "Labobeli\n"
day4: .asciz "Laboraro\n"
day5: .asciz "Labone\n"
day6: .asciz "Moqebelo\n"
day7: .asciz "Mokibelo\n"

.text
.globl _start
_start:
    la a0, prompt
    li a7, 4
    ecall

    li a7, 5
    ecall
    mv t0, a0

    li t1, 1
    beq t0, t1, print_day1
    li t1, 2
    beq t0, t1, print_day2
    li t1, 3
    beq t0, t1, print_day3
    li t1, 4
    beq t0, t1, print_day4
    li t1, 5
    beq t0, t1, print_day5
    li t1, 6
    beq t0, t1, print_day6
    li t1, 7
    beq t0, t1, print_day7

    # else error
    la a0, err
    li a7, 4
    ecall
    j finish

print_day1:
    la a0, day1
    li a7, 4
    ecall
    j finish
print_day2:
    la a0, day2
    li a7, 4
    ecall
    j finish
print_day3:
    la a0, day3
    li a7, 4
    ecall
    j finish
print_day4:
    la a0, day4
    li a7, 4
    ecall
    j finish
print_day5:
    la a0, day5
    li a7, 4
    ecall
    j finish
print_day6:
    la a0, day6
    li a7, 4
    ecall
    j finish
print_day7:
    la a0, day7
    li a7, 4
    ecall
    j finish

finish:
    li a7, 10
    ecall
