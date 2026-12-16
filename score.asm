# Term Project
# Author: Estrella Avila
# Date: 04-03-2026

.include "SysCalls.asm"
.data
space:          .asciiz " "
newline:        .asciiz "\n"
winner_msg:     .asciiz "Winner: Player "
blackHoleMsg:   .asciiz "Black hole spot: "
playerScoreMsg: .asciiz "Player score around black hole: "
compScoreMsg:   .asciiz "Computer score around black hole: "
tie_msg:        .asciiz "Winner: Tie\n"

adjacency:
	.word 2, 3, 0, 0, 0, 0
	.word 1, 3, 4, 5, 0, 0
	.word 1, 2, 5, 6, 0, 0
	.word 2, 5, 7, 8, 0, 0
	.word 2, 3, 4, 6, 8, 9
	.word 3, 5, 9, 10, 0, 0
	.word 4, 8, 11, 12, 0, 0
	.word 4, 5, 7, 9, 12, 13
	.word 5, 6, 8, 10, 13, 14
	.word 6, 9, 14, 15, 0, 0
	.word 7, 12, 16, 17, 0, 0
	.word 7, 8, 11, 13, 17, 18
	.word 8, 9, 12, 14, 18, 19
	.word 9, 10, 13, 15, 19, 20
	.word 10, 14, 20, 21, 0, 0
	.word 11, 17, 0, 0, 0, 0
	.word 11, 12, 16, 18, 0, 0
	.word 12, 13, 17, 19, 0, 0
	.word 13, 14, 18, 20, 0, 0
	.word 14, 15, 19, 21, 0, 0
	.word 15, 20, 0, 0, 0, 0

.text
.globl scoreGame
.globl winner

scoreGame:
	#stack registers
	addiu $sp, $sp, -20
	sw $ra, 16($sp)
	sw $s0, 12($sp)
	sw $s1,  8($sp)
	sw $s2,  4($sp)
	sw $s3,  0($sp)

	move $s2, $a0		#board base
	li $s0, 0		#index i = 0

findBlackHole:
	beq $s0, 21, scoreDone
	
	sll $t0, $s0, 2
	addu $t1, $s2, $t0
	lw $t2, 0($t1)
	
	beq $t2, $zero, foundBlackHole
	
	addiu $s0, $s0, 1
	j findBlackHole

foundBlackHole:
	addiu $s1, $s0, 1	#black hole position = index + 1
	
	la $a0, blackHoleMsg
	li $v0, SysPrintString
	syscall

	move $a0, $s1
	li $v0, SysPrintInt
	syscall

	la $a0, newline
	li $v0, SysPrintString
	syscall

	move $a0, $s1		#black hole position
	move $a1, $s2		#board base
	jal winner

scoreDone:
	lw $s3,  0($sp)
	lw $s2,  4($sp)
	lw $s1,  8($sp)
	lw $s0, 12($sp)
	lw $ra, 16($sp)
	addiu $sp, $sp, 20
	jr $ra

winner:
	#stack registers
	addiu $sp, $sp, -20
	sw $ra, 16($sp)
	sw $s0, 12($sp)
	sw $s1,  8($sp)
	sw $s2,  4($sp)
	sw $s3,  0($sp)

	#save registers
	move $s2, $a1		#board base
	move $s3, $a0		#black hole position
	
	#score starts
	li $s0, 0		#player score
	li $s1, 0		#computer score
	
	#get adjacency row
	addiu $t0, $s3, -1
	li $t1, 24
	mul $t2, $t0, $t1
	la $t3, adjacency
	addu $t3, $t3, $t2
	
	li $t4, 0		#neighbor counter

loop:
	beq $t4, 6, done
	
	sll $t5, $t4, 2
	addu $t6, $t3, $t5
	lw $t7, 0($t6)		#neighbor position
	
	beq $t7, $zero, noScore
	
	addiu $t8, $t7, -1
	sll $t8, $t8, 2
	addu $t9, $s2, $t8
	lw $a0, 0($t9)
	
	beq $a0, $zero, noScore
	bltz $a0, P2Point
	
	addu $s0, $s0, $a0	#player score
	j noScore
	
P2Point:
	subu $t0, $zero, $a0
	addu $s1, $s1, $t0
	
noScore:
	addiu $t4, $t4, 1
	j loop
	
done:
	la $a0, playerScoreMsg
	li $v0, SysPrintString
	syscall
	
	move $a0, $s0
	li $v0, SysPrintInt
	syscall
	
	la $a0, newline
	li $v0, SysPrintString
	syscall
	
	la $a0, compScoreMsg
	li $v0, SysPrintString
	syscall
	
	move $a0, $s1
	li $v0, SysPrintInt
	syscall
	
	la $a0, newline
	li $v0, SysPrintString
	syscall
	
	#winner logic with tie case
	slt $t8, $s1, $s0	#computer score < player score
	bne $t8, $zero, player2

	slt $t8, $s0, $s1	#player score < computer score
	bne $t8, $zero, player1

tie:
	la $a0, tie_msg
	li $v0, SysPrintString
	syscall
	
	li $v0, 0
	j end
    	
player2:
	la $a0, winner_msg
	li $v0, SysPrintString
	syscall
    	
	li $a0, 2
	li $v0, SysPrintInt
	syscall
	
	la $a0, newline
	li $v0, SysPrintString
	syscall
    	
	li $v0, 2
	j end
    	
player1:
	la $a0, winner_msg
	li $v0, SysPrintString
	syscall
    	
	li $a0, 1
	li $v0, SysPrintInt
	syscall
	
	la $a0, newline
	li $v0, SysPrintString
	syscall
    	
	li $v0, 1
	
end:
	lw $s3,  0($sp)
	lw $s2,  4($sp)
	lw $s1,  8($sp)
	lw $s0, 12($sp)
	lw $ra, 16($sp)
	addiu $sp, $sp, 20
	jr $ra
