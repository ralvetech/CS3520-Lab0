    .data
prompt: .asciz "Enter day number (1-7): "
d1: .asciz "Sontaha\n"     # Sunday
d2: .asciz "Mantaha\n"     #Monday
d3: .asciz "Labobedi\n"    # Tuesday
d4: .asciz "Laboraro\n"    # Wednesday
d5: .asciz "Labone\n"      # Thursday 
d6: .asciz "Labohlano\n"   # Friday
d7: .asciz "Moqebelo\n"    # Saturday
err: .asciz "Error: enter 1..7\n"

    .text
    .globl _start
_start:
    la   a0, prompt
    li   a7, 4
    ecall

    li   a7, 5
    ecall      # read day number -> a0
    mv   t0, a0

    li   t1, 1
    beq  t0, t1, day1
    li   t1, 2
    beq  t0, t1, day2
    li   t1, 3
    beq  t0, t1, day3
    li   t1, 4
    beq  t0, t1, day4
    li   t1, 5
    beq  t0, t1, day5
    li   t1, 6
    beq  t0, t1, day6
    li   t1, 7
    beq  t0, t1, day7

    # else error
    la   a0, err
    li   a7, 4
    ecall
    j exit

day1:
    la   a0, d1
    li   a7, 4
    ecall
    j exit
day2:
    la   a0, d2
    li   a7, 4
    ecall
    j exit
day3:
    la   a0, d3
    li   a7, 4
    ecall
    j exit
day4:
    la   a0, d4
    li   a7, 4
    ecall
    j exit
day5:
    la   a0, d5
    li   a7, 4
    ecall
    j exit
day6:
    la   a0, d6
    li   a7, 4
    ecall
    j exit
day7:
    la   a0, d7
    li   a7, 4
    ecall
    j exit

exit:
    li   a7, 10
    ecall
