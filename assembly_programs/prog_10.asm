.data
msg_input:     .asciiz "Enter monthly sales figure: "
msg_armstrong: .asciiz "Sales is an Armstrong number\n"
msg_notarm:    .asciiz "Sales is not an Armstrong number\n"
msg_bits:      .asciiz "Bits 6-8 decimal value: "

.text
main:
   
    li $v0, 4               
    la $a0, msg_input
    syscall

    li $v0, 5              
    syscall
    move $t1, $v0           

    
    move $t4, $t1           
    li $t5, 0               
count_digits:
    beq $t4, $zero, digits_done
    div $t4, $t4, 10
    addi $t5, $t5, 1
    j count_digits
digits_done:

    
    move $t4, $t1           
    li $t3, 0               
sum_digits:
    beq $t4, $zero, check_arm
    rem $t6, $t4, 10        
    move $t7, $t6           
    li $t8, 1              
    li $t9, 1               
pow_loop:
    bgt $t8, $t5, pow_done
    mul $t9, $t9, $t7       
    addi $t8, $t8, 1
    j pow_loop
pow_done:
    add $t3, $t3, $t9       
    div $t4, $t4, 10
    j sum_digits


check_arm:
    beq $t3, $t1, arm_yes
    j arm_no

arm_yes:
    li $v0, 4
    la $a0, msg_armstrong
    syscall
    j bits_extract

arm_no:
    li $v0, 4
    la $a0, msg_notarm
    syscall


bits_extract:
    srl $t2, $t1, 5         
    andi $t2, $t2, 0x7      

    li $v0, 4
    la $a0, msg_bits
    syscall

    li $v0, 1              
    move $a0, $t2
    syscall


    li $v0, 10
    syscall
