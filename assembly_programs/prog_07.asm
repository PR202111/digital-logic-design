.data
A: .word 15

.text
main:
    lw $t0, A           
    sub $t1, $zero, $t0 
    add $t2, $t0, $t1  

    li $v0, 1
    move $a0, $t2
    syscall

    li $v0, 10
    syscall
