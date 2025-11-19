	.data
	message_1: .asciiz "\nInput the first number: \n"
	message_2: .asciiz "\nInput the second number:\n"
	message_3: .asciiz "\nThe subctration result is:\n"
	
	.text
	
	.globl main

main:
	
	li $v0, 4
	la $a0, message_1
	syscall
	
	li $v0, 5
	syscall
	move $t0, $v0 
	
	li $v0, 4
	la $a0, message_2
	syscall

	li $v0, 5
	syscall
	move $t1, $v0 

	li $v0, 4
	la $a0, message_3
	syscall
	
	sub $s0, $t0, $t1
	
	li $v0, 1
	add $a0, $s0, $zero 
	syscall
	