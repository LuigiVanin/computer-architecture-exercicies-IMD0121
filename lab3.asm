	.data
	message_1: .asciiz "Response of the allocation is:\n"
	message_2: .asciiz "\nProgram finshed with success!:\n"
	
	.text
	
	.globl main

main:
	addi $t0, $zero, 100
	
	# Print the value on the message_1 as a string with syscall
	li $v0, 4
	la $a0, message_1
	syscall
	
	# Print the value on the register $t0 with a syscall
	li $v0, 1
	move $a0, $t0
	syscall
	
	# Print the value on the message_2 as a string using syscall
	li $v0, 4
	la $a0, message_2
	syscall

	