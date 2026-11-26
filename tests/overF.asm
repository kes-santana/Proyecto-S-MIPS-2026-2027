.text
.globl main
main:
    li $t0, 0x7FFFFFFF
    li $t1, 1

    add $t2, $t0, $t1
    # Resultado: 0x80000000

    addi $a0, $t2, 48
    li $v0, 11
    syscall              # Imprime: '0'

    li $v0, 10
    syscall
