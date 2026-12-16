# Term Project
# Author: Estrella Avila
# Date: 04-03-2026

.include "SysCalls.asm"

.text
.globl main

main:
	jal printIntro
	jal resetBoard

	li $s0, 1		#player number starts at 1
	li $s1, 1		#computer number starts at 1

gameLoop:
	bgt $s0, 10, gameDone

	#show current board before player move
	la $a0, board
	jal displayBoard

	#player move
	move $a0, $s0
	jal getPlayerMove	#returns chosen spot in $v0

	move $a0, $v0		#spot
	move $a1, $s0		#value
	jal placePlayerMove

	#show updated board after player move
	la $a0, board
	jal displayBoard

	#computer move
	move $a0, $s1
	jal computerMove

	addiu $s0, $s0, 1
	addiu $s1, $s1, 1
	j gameLoop

gameDone:
	#show completed board
	la $a0, board
	jal displayBoard

	#score final board
	la $a0, board
	jal scoreGame

	li $v0, SysExit
	syscall