
.data
A: .word 3, 9, -2, 15, 7
n: .word 5

.text
main:
    la $s0, A
    lw $s1, n
    #lw $s1, 0($s1)

    li $t0, 0       # i = 0 (desplazamiento)
    li $t1, 0       # contador = 0
    li $t5, 0

ciclo:
    beq $t5, $s1, fin # alternativa: comparar con n*4
    add $t2, $t0, $s0
    lw $t3, 0($t2)

    slti $t4, $t3, 7
    bne $t4, $zero, sig

    addi $t1, $t1, 1

sig:
    addi $t0, $t0, 4
    addi $t5, $t5, 1
    j ciclo

fin:
    li $v0, 11
    move $a0, $t1
    addi $a0, $t1, 48
    syscall

    li $v0, 10
    syscall





#.data
#A: .word 3, 9, -2, 15, 7
#n: .word 5
#.text
#main: la $s0, A
#la $s1, n
#lw $s1, 0($s1)
#li $t0, 0 # i = 0
#li $t1, 0 # contador = 0
#ciclo: beq $t0, $s1, fin
#add $t2, $t0, $s0 # dir. de A[i]
#lw $t3, 0($t2) # $t3 = A[i]
#slti $t4, $t3, 7 # $t4 = (A[i] < 7)
#bne $t4, $zero, sig # si A[i]<=6, no contar
#addi $t1, $t1, 1
#sig: addi $t0, $t0, 4
#j ciclo
#fin: li $v0, 1 # imprimir contador
#move $a0, $t1
#syscall
#li $v0, 10
#syscall
