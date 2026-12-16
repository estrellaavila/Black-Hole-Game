# Term Project
# Author: Estrella Avila
# Date: 04-03-2026

.include "SysCalls.asm"

.data
compMsg1: .asciiz "Computer placed number "
compMsg2: .asciiz " in spot "
newline:  .asciiz "\n"

.text
.globl computerMove

computerMove:
	#stack registers
	addiu $sp, $sp, -24
	sw $ra, 20($sp)
	sw $s0, 16($sp)
	sw $s1, 12($sp)
	sw $s2,  8($sp)
	sw $s3,  4($sp)
	sw $s4,  0($sp)

	move $s0, $a0		#computer number to place

	jal countOpenSpots
	move $s1, $v0		#number of open spots

	#random number from 0 to openSpots-1
	li $a0, 0
	move $a1, $s1
	li $v0, SysRandIntRange
	syscall
	move $s2, $a0		#random open-slot index

	li $s3, 1		#board spot number
	li $s4, 0		#count of open spots seen

findSpotLoop:
	bgt $s3, 21, endComputerMove

	move $a0, $s3
	jal isOpenSpot
	beq $v0, $zero, nextSpot

	beq $s4, $s2, chooseThisSpot
	addiu $s4, $s4, 1

nextSpot:
	addiu $s3, $s3, 1
	j findSpotLoop

chooseThisSpot:
	move $a0, $s3		#spot number
	move $a1, $s0		#computer value
	jal placeComputerMove	#stores as negative

	la $a0, compMsg1
	li $v0, SysPrintString
	syscall

	move $a0, $s0
	li $v0, SysPrintInt
	syscall

	la $a0, compMsg2
	li $v0, SysPrintString
	syscall

	move $a0, $s3
	li $v0, SysPrintInt
	syscall

	la $a0, newline
	li $v0, SysPrintString
	syscall

endComputerMove:
	lw $s4,  0($sp)
	lw $s3,  4($sp)
	lw $s2,  8($sp)
	lw $s1, 12($sp)
	lw $s0, 16($sp)
	lw $ra, 20($sp)
	addiu $sp, $sp, 24
	jr $ra