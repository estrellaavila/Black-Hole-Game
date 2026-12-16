# Term Project
# Author: Estrella Avila
# Date: 04-03-2026

.include "SysCalls.asm"

.data
space:   .asciiz " "
newline: .asciiz "\n"
openB:   .asciiz "[ "
closeB:  .asciiz " ]"

.text
.globl displayBoard
displayBoard:
	#stack registers
	addiu $sp, $sp, -20
	sw $ra, 16($sp)
	sw $s0, 12($sp)
	sw $s1,  8($sp)
	sw $s2,  4($sp)
	sw $s3,  0($sp)
	
	move $s2, $a0	#base address of board
	li $s0, 0	#index
	li $s1, 1	#row size

rowLoop:
	bgt $s1, 6, done
	
	#indent (6 - row)
	li $t0, 6
	subu $t1, $t0, $s1
	
indentLoop:
	beq $t1, $zero, printRow
	
	la $a0, space
	li $v0, SysPrintString
	syscall
	
	la $a0, space
	li $v0, SysPrintString
	syscall
	
	addiu $t1, $t1, -1
	j indentLoop

printRow:
	move $s3, $s1
	
cellLoop:
	beq $s3, $zero, nextRow
	
	sll $t0, $s0, 2
	addu $t1, $s2, $t0
	lw $t2, 0($t1)
	
	#print "[ "
	la $a0, openB
	li $v0, SysPrintString
	syscall
	
	beq $t2, $zero, printIndex
	
	#print stored value directly
	#positive = player, negative = computer
	move $a0, $t2
	li $v0, SysPrintInt
	syscall
	j closeCell

printIndex:
	addiu $t3, $s0, 1
	move $a0, $t3
	li $v0, SysPrintInt
	syscall

closeCell:
	#print " ]"
	la $a0, closeB
	li $v0, SysPrintString
	syscall
	
	#space between cells
	la $a0, space
	li $v0, SysPrintString
	syscall
	
	addiu $s0, $s0, 1
	addiu $s3, $s3, -1
	j cellLoop

nextRow:
	la $a0, newline
	li $v0, SysPrintString
	syscall
	
	addiu $s1, $s1, 1
	j rowLoop

done:
	#formatting
	la $a0, newline
	li $v0, SysPrintString
	syscall
	
	#restore stack registers
	lw $s3,  0($sp)
	lw $s2,  4($sp)
	lw $s1,  8($sp)
	lw $s0, 12($sp)
	lw $ra, 16($sp)
	addiu $sp, $sp, 20
	jr $ra