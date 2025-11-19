	.data
	message: .asciiz "Response of the calculation is:\n"
	
	.text
	
	.globl main

main:
	li $t0, 45
	li $t1, 120
	add $s0, $t0, $t1

	li $v0, 4
	la $a0, message
	syscall
			
	li $v0, 1
	move $a0, $s0
	syscall