.data
num1: .word 10
num2: .word 5
op: .word 42       # ASCII '*' for multiplication
msg: .asciiz "Result: "

.text
main:
    lw $t0, num1
    lw $t1, num2
    lw $t2, op

    li $t3, 43        # '+'
    beq $t2, $t3, add_op
    li $t3, 45        # '-'
    beq $t2, $t3, sub_op
    li $t3, 42        # '*'
    beq $t2, $t3, mul_op
    li $t3, 47        # '/'
    beq $t2, $t3, div_op

    j exit

add_op:
    add $t4, $t0, $t1
    j print_result
sub_op:
    sub $t4, $t0, $t1
    j print_result
mul_op:
    mul $t4, $t0, $t1
    j print_result
div_op:
    div $t0, $t1
    mflo $t4

print_result:
    li $v0, 4
    la $a0, msg
    syscall
    li $v0, 1
    move $a0, $t4
    syscall

exit:
    li $v0, 10
    syscall
