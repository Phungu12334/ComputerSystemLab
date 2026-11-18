# Name: Nguyen Ngo Bao Phuc
# Student ID: 26560047
# Purpose: TN2 - clamp(x, lo, hi) limits a score to [lo, hi]
.text
.globl main
main:
    li $v0, 5
    syscall
    add $a0, $v0, $zero
    addi $a1, $zero, 0
    addi $a2, $zero, 100
    jal clamp
    add $a0, $v0, $zero
    li $v0, 1
    syscall
    li $v0, 10
    syscall
# clamp(x = $a0, lo = $a1, hi = $a2): returns x limited to [lo, hi] in $v0
clamp:
    slt $t0, $a0, $a1        # x < lo ?
    beq $t0, $zero, check_hi
    add $v0, $a1, $zero      # result = lo
    jr $ra
check_hi:
    slt $t0, $a2, $a0        # hi < x ?
    beq $t0, $zero, keep_x
    add $v0, $a2, $zero      # result = hi
    jr $ra
keep_x:
    add $v0, $a0, $zero      # result = x
    jr $ra
