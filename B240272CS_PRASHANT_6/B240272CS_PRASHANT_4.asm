.data
arr: .word 10,20,30,40,50
n: .word 5
key: .word 30
msg_found: .asciiz "Element found\n"
msg_notfound: .asciiz "Element not found\n"

.text
main:
    lw $t0, key
    lw $t1, n
    la $t2, arr
    li $t3, 0             

search_loop:
    beq $t3, $t1, not_found
    lw $t4, 0($t2)
    beq $t4, $t0, found
    addi $t2, $t2, 4
    addi $t3, $t3, 1
    j search_loop

found:
    li $v0, 4
    la $a0, msg_found
    syscall
    j exit

not_found:
    li $v0, 4
    la $a0, msg_notfound
    syscall

exit:
    li $v0, 10
    syscall
