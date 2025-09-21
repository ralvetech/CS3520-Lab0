    .data
prompt: .asciz "Enter a positive integer: "
error:  .asciz "Error: Please enter a non-negative integer.\n"
result: .asciz "The factorial is: "

    .text
    .globl _start
_start:

    # Instead of reading from user, we hardcode an integer e.g n=5
    li   t0, 5

    blt  t0, x0, print_error   # if n < 0, error

    li   t1, 1     # factorial = 1
    li   t2, 1     # i = 1

loop:
    bgt  t2, t0, done   # if i > n, finished
    mul  t1, t1, t2     # factorial *= i
    addi t2, t2, 1
    j    loop

done:
    # print "The factorial is: "
    la   a0, result
    li   a7, 4
    ecall

    # print integer result (in t1)
    mv   a0, t1
    li   a7, 1
    ecall

    j exit

print_error:
    la   a0, error
    li   a7, 4
    ecall

exit:
    li   a7, 10
    ecall


