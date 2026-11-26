.text
.globl main
main:
    li $t0, 0x80000000
    li $t1, 1

    sub $t2, $t0, $t1
    # Resultado: 0x7FFFFFFF

    addi $a0, $t2, 48
    li $v0, 11
    syscall              # Imprime: '/' (ASCII 47)

    li $v0, 10
    syscall
