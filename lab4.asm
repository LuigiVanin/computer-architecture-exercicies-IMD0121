	.data
	message_1: .asciiz "\nResultado $t0: \n"
	message_2: .asciiz "\nResultado $s0: \n"
		
	.text
	.globl main
	
main:
	li $t0, 10
	li $s0, 20
	j start
	
			
start:
	addi $t0, $t0, 1
	j A_step

A_step:
	addi $t0, $t0, 1
	j B_step

B_step:
	addi $t0, $t0, 1
	j C_step

C_step:
	addi $t0, $t0, 1
	j D_step
	
D_step:
	addi $t0, $t0, 1
	j end	

end:
	li $v0, 4
	la $a0, message_1
	syscall	
	
	li $v0, 1
	move $a0, $t0
	syscall	

	li $v0, 4
	la $a0, message_2
	syscall	

	li $v0, 1
	move $a0, $s0
	syscall			
									
	li $v0, 10 # Syscall for terminating the program
	syscall