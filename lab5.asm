	.data
	message_1: .asciiz "Resultado $t0: \n"
	message_2: .asciiz "\nResultado $s0: \n"
	
	.text
	.globl main
	
main:
	li $t0, 20
	li $s0, 10
		
	jal coputation
	jal print_result

	j end	
	

coputation:
	addi $t0, $t0, 1
	addi $t0, $t0, 1
	addi $t0, $t0, 1
	addi $t0, $t0, 1
	addi $t0, $t0, 1
	jr $ra

print_result:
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
	
	jr $ra

end:
	li $v0, 10
	syscall

	