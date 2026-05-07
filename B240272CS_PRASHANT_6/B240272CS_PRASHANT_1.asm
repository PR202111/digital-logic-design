.data
num: .word 1232          
msg_yes: .asciiz "Number is a palindrome\n"
msg_no:  .asciiz "Number is not a palindrome\n"

.text
main:
    lw $t0, num           
    move $t1, $t0        
    li $t2, 0             

reverse_loop:
    beq $t0, $zero, check_palindrome
    rem $t3, $t0, 10      
    mul $t2, $t2, 10      
    add $t2, $t2, $t3     
    div $t0, $t0, 10      
    j reverse_loop

check_palindrome:
    beq $t1, $t2, print_yes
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
