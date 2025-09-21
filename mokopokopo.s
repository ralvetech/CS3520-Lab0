    .data
prompt: .asciz "Enter litres (integer): "
label1: .asciz "Makopokopo (20L units): "
label2: .asciz "Remaining litres: "

    .text
    .globl _start
_start:
    la   a0, prompt
    li   a7, 4
    ecall

    li   a7, 5
    ecall          # read litres -> a0
    mv   t0, a0    # litres in t0

    # makopokopo = litres / 20
    li   t1, 20
    div  t2, t0, t1   # t2 = litres / 20   (requires M extension)
    rem  t3, t0, t1   # t3 = litres % 20

    # print label1 and value
    la   a0, label1
    li   a7, 4
    ecall
    mv   a0, t2
    li   a7, 1
    ecall

    # newline (optional)
    la   a0, label2
    li   a7, 4
    ecall
    mv   a0, t3
    li   a7, 1
    ecall

    li   a7, 10
    ecall
