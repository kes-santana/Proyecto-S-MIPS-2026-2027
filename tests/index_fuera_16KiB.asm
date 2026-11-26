.data
.align 2
memoria: .space 16384

.text
.globl main
main:
    la $t0, memoria
    li $t1, 5

    # Ultima palabra valida
    sw $t1, 16380($t0)

    addi $a0, $t1, 48
    li $v0, 11
    syscall              # Imprime: '5'

    # Primera palabra fuera de rango
    sw $t1, 16384($t0)

    addi $a0, $t1, 48
    li $v0, 11
    syscall              # Imprime: '5' si se continua

    li $v0, 10
    syscall