.text
.globl main
main:
    li $t0, 0x7FFFFFFF

    addi $t2, $t0, 1
    # Resultado: 0x80000000

    addi $a0, $t2, 48
    li $v0, 11
    syscall              # Imprime: '0'

    li $v0, 10
    syscall