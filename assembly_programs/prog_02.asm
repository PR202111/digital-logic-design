.data
num: .word 28
msg_yes: .asciiz "Number is Perfect\n"
msg_no: .asciiz "Number is not Perfect\n"

.text
main:
    lw $t0, num
    li $t1, 1 # divisor
    li $t2, 0 # sum

sum_loop:
    bge $t1, $t0, check_perfect
    rem $t3, $t0, $t1
    bne $t3, $zero, skip 
    add $t2, $t2, $t1

skip:
    addi $t1, $t1, 1
    j sum_loop

check_perfect:
    beq $t0 $t2 print_yes
    j print_no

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

