# CS2340 Term Project
# Author: Estrella Avila
# Date: 04-03-2026
# Message printing procedures.

.include "SysCalls.asm"

.data
introMsg: .asciiz "Black Hole Game\nLowest score around the black hole wins.\nPositive numbers belong to the player.\nNegative numbers belong to the computer.\nEmpty spaces show their spot number.\nChoose open spots from 1 to 21.\n\n"

invalidMsg:   .asciiz "Invalid spot. Please enter a number from 1 to 21.\n"
takenMsg:     .asciiz "That space is already taken. Please choose another spot.\n"
playerWinMsg: .asciiz "Congratulations! You won the game.\n"
compWinMsg:   .asciiz "Computer wins. Try again.\n"
tieMsg:       .asciiz "The game is a tie.\n"

.text
.globl printIntro
.globl printInvalidSpot
.globl printTakenSpot
.globl printPlayerWins
.globl printComputerWins
.globl printTie

printIntro:
	la $a0, introMsg
	li $v0, SysPrintString
	syscall
	jr $ra

printInvalidSpot:
	la $a0, invalidMsg
	li $v0, SysPrintString
	syscall
	jr $ra

printTakenSpot:
	la $a0, takenMsg
	li $v0, SysPrintString
	syscall
	jr $ra

printPlayerWins:
	la $a0, playerWinMsg
	li $v0, SysPrintString
	syscall
	jr $ra

printComputerWins:
	la $a0, compWinMsg
	li $v0, SysPrintString
	syscall
	jr $ra

printTie:
	la $a0, tieMsg
	li $v0, SysPrintString
	syscall
	jr $ra