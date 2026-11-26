.data
.align 2
dato: .word 0

.text
.globl main
main:
    la $t0, dato
    li $t1, 5

    sw $t1, 1($t0)       # Error de alineacion en MARS

    addi $a0, $t1, 48
    li $v0, 11
    syscall              # Imprime: '5'
    li $v0, 10
    syscall
