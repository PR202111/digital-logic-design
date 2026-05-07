.data

num1: .word 4
num2: .word 4
msg_yes: .asciiz "Sum is Prime\n"
msg_no: .asciiz "Sum is not a Prime\n"

.text

main:
    lw $t0, num1
    lw $t1, num2
    add $t2, $t1, $t0

    li $t3, 2

loop:
    mul $t4, $t3, $t3
    bgt $t4, $t2, print_yes
    rem $t5, $t2, $t4
    beq $t5 $zero print_no
    addi $t3, $t3, 1
    j loop

print_yes:
    li $v0, 4
    la $a0, msg_yes
    syscall
    j exit

print_no:
    li $v0, 4
    la $a0, msg_no
    syscall

exit:
    li $v0, 10
    syscall
