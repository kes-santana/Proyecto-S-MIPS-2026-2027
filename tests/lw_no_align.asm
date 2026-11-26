.data
.align 2
dato: .word 123

.text
.globl main
main:
    la $t0, dato

    lw $t1, 0($t0)       # Correcto
    addi $a0, $t1, 48
    li $v0, 11
    syscall              # Imprime: '{' (123 + 48 = 171)
    lw $t1, 1($t0)       # Error de alineacion en MARS
    addi $a0, $zero, 48
    li $v0, 11
    syscall              # Imprime: '0' si se recupera de la excepcion
    li $v0, 10
    syscall 