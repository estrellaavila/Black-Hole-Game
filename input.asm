# Term Project
# Author: Estrella Avila
# Date: 04-03-2026

.include "SysCalls.asm"

.data
playerPrompt1: .asciiz "Your turn. Place number "
playerPrompt2: .asciiz " in spot (1-21): "

.text
.globl getPlayerMove

getPlayerMove:
	#stack registers
	addiu $sp, $sp, -12
	sw $ra, 8($sp)
	sw $s0, 4($sp)
	sw $s1, 0($sp)

	move $s0, $a0		#number player is placing

inputLoop:
	la $a0, playerPrompt1
	li $v0, SysPrintString
	syscall

	move $a0, $s0
	li $v0, SysPrintInt
	syscall

	la $a0, playerPrompt2
	li $v0, SysPrintString
	syscall

	li $v0, SysReadInt
	syscall
	move $s1, $v0		#entered spot

	blt $s1, 1, badInput
	bgt $s1, 21, badInput

	move $a0, $s1
	jal isOpenSpot
	beq $v0, $zero, takenInput

	move $v0, $s1

	lw $s1, 0($sp)
	lw $s0, 4($sp)
	lw $ra, 8($sp)
	addiu $sp, $sp, 12
	jr $ra

badInput:
	jal printInvalidSpot
	j inputLoop

takenInput:
	jal printTakenSpot
	j inputLoop