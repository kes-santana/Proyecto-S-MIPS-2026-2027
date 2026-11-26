.text
.globl main
main:
    li $t0, 0x00400002
    jr $t0               # Salto no alineado

    li $a0, 48
    li $v0, 11
    syscall              # No deberia ejecutarse si el salto se realiza
    li $v0, 10
    syscall
