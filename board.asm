# Term Project
# Author: Estrella Avila
# Date: 04-03-2026

.include "SysCalls.asm"

.data
.globl board
board:
	.word 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0

.text
.globl resetBoard
.globl isOpenSpot
.globl placePlayerMove
.globl placeComputerMove
.globl countOpenSpots

resetBoard:
	addiu $sp, $sp, -12
	sw $s0, 8($sp)
	sw $s1, 4($sp)
	sw $ra, 0($sp)

	la $s0, board
	li $s1, 21

resetLoop:
	beq $s1, $zero, resetDone
	sw $zero, 0($s0)
	addiu $s0, $s0, 4
	addiu $s1, $s1, -1
	j resetLoop

resetDone:
	lw $ra, 0($sp)
	lw $s1, 4($sp)
	lw $s0, 8($sp)
	addiu $sp, $sp, 12
	jr $ra


# a0 = spot number 1..21
# v0 = 1 if open, 0 if not open
isOpenSpot:
	blt $a0, 1, notOpen
	bgt $a0, 21, notOpen

	addiu $t0, $a0, -1
	sll $t0, $t0, 2
	la $t1, board
	addu $t1, $t1, $t0
	lw $t2, 0($t1)

	bne $t2, $zero, notOpen
	li $v0, 1
	jr $ra

notOpen:
	move $v0, $zero
	jr $ra


# a0 = spot number
# a1 = player value (positive)
placePlayerMove:
	addiu $t0, $a0, -1
	sll $t0, $t0, 2
	la $t1, board
	addu $t1, $t1, $t0
	sw $a1, 0($t1)
	jr $ra


# a0 = spot number
# a1 = computer value
# stored as negative
placeComputerMove:
	addiu $t0, $a0, -1
	sll $t0, $t0, 2
	la $t1, board
	addu $t1, $t1, $t0
	subu $t2, $zero, $a1
	sw $t2, 0($t1)
	jr $ra


# v0 = number of open spots
countOpenSpots:
	addiu $sp, $sp, -16
	sw $s0, 12($sp)
	sw $s1, 8($sp)
	sw $s2, 4($sp)
	sw $ra, 0($sp)

	la $s0, board
	li $s1, 21
	li $s2, 0

countLoop:
	beq $s1, $zero, countDone
	lw $t0, 0($s0)
	bne $t0, $zero, nextCount
	addiu $s2, $s2, 1

nextCount:
	addiu $s0, $s0, 4
	addiu $s1, $s1, -1
	j countLoop

countDone:
	move $v0, $s2
	lw $ra, 0($sp)
	lw $s2, 4($sp)
	lw $s1, 8($sp)
	lw $s0, 12($sp)
	addiu $sp, $sp, 16
	jr $ra