# Name: Nguyen Ngo Bao Phuc
# Student ID: 26560047
# Purpose: TN1 - call two procedures (stars, sep) with jal / jr $ra
.data
title:    .asciiz "SCORE REPORT\n"
endMsg:   .asciiz "END\n"
line:     .asciiz "----------\n"
starLine: .asciiz "**********\n"
.text
.globl main
main:
    jal stars
    li $v0, 4
    la $a0, title
    syscall
    jal sep
    li $v0, 4
    la $a0, endMsg
    syscall
    jal stars
    li $v0, 10
    syscall
# sep: prints a separator line
sep:
    li $v0, 4
    la $a0, line
    syscall
    jr $ra
# stars: prints a line of stars
stars:
    li $v0, 4
    la $a0, starLine
    syscall
    jr $ra
