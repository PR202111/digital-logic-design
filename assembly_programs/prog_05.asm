.data
n: .word 4     
msg: .asciiz "Fibonacci number: "

.text
main:
    lw $t0, n      
    li $t1, 0      
    li $t2, 1       
    li $t3, 1 
         
fib_loop:
    beq $t3, $t0, done
    add $t4, $t1, $t2  
    move $t1, $t2
    move $t2, $t4
    addi $t3, $t3, 1
    j fib_loop

done:
    li $v0, 4
    la $a0, msg
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 10
    syscall
