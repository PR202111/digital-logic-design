.data
str: .asciiz "Hello MIPS"
msg: .asciiz "Converted string: "

.text
main:
    la $t0, str
loop:
    lb $t1, 0($t0)
    beq $t1, $zero, print_result
    blt $t1, 65, next
    bgt $t1, 122, next
    li $t2, 97
    li $t3, 122
    ble $t1, $t3, check_upper
    j next
check_upper:
    li $t2, 65
    li $t3, 90
    ble $t1, $t3, make_lower
    j make_upper
make_lower:
    li $t4, 32
    add $t1, $t1, $t4
    sb $t1, 0($t0)
    j next
make_upper:
    li $t4, 32
    sub $t1, $t1, $t4
    sb $t1, 0($t0)
next:
    addi $t0, $t0, 1
    j loop

print_result:
    li $v0, 4
    la $a0, msg
    syscall
    li $v0, 4
    la $a0, str
    syscall

    li $v0, 10
    syscall
