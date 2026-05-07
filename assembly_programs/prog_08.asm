.data
stack: .space 20      
top:   .word -1
msg_push: .asciiz "Pushed\n"
msg_pop:  .asciiz "Popped\n"

.text
main:
    # PUSH 10
    lw $t0, top
    addi $t0, $t0, 1
    li $t1, 10
    la $t2, stack
    sw $t1, 0($t2)
    sw $t0, top
    li $v0, 4
    la $a0, msg_push
    syscall

    # POP
    lw $t0, top
    la $t2, stack
    lw $t1, 0($t2)
    addi $t0, $t0, -1
    sw $t0, top
    li $v0, 4
    la $a0, msg_pop
    syscall

    li $v0, 10
    syscall
