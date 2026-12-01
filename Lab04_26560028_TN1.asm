# CSBU102 - LAB 04 - TN1
# Full name: Nguyễn Nam Khánh
# Student ID: 26560028
# Purpose: Scale a quiz score by four using two nested calls to twice.

.data
msg:    .asciiz "Score out of 100: "
.text
.globl main
main:
    addi $a0, $zero, 18     # quiz score out of 25
    jal  times4             # $v0 = times4(18)
    add  $s0, $v0, $zero    # keep the result
    li   $v0, 4
    la   $a0, msg
    syscall
    li   $v0, 1
    add  $a0, $s0, $zero
    syscall
    li   $v0, 10
    syscall

# times4(x): returns 4 * x in $v0 by calling twice two times
times4:
    addi $sp, $sp, -4       # make room for one word
    sw   $ra, 0($sp)
    jal  twice              # $v0 = 2 * x
    add  $a0, $v0, $zero
    jal  twice              # $v0 = 4 * x
    lw   $ra, 0($sp)
    addi $sp, $sp, 4
    jr   $ra

# twice(x): returns x + x in $v0 (a leaf procedure)
twice:
    add  $v0, $a0, $a0
    jr   $ra
