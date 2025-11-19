	.data
	message_1: .asciiz "Resultado: \n"
	message_2: .asciiz "Input the first number:"
	message_3: .asciiz "Input the second number:"	
	message_4: .asciiz "Input the type of operation(0 for addition and 1 for subtraction):"
	message_5: .asciiz "Error: the operation type is not valid(Only 0 or 1 are valid)."

	.text
	.globl main

main:

	li $v0, 4
	la $a0, message_2
	syscall
	
	li $v0, 5
	syscall
	move $t0, $v0

	li $v0, 4
	la $a0, message_3
	syscall

	li $v0, 5
	syscall
	move $t1, $v0

	li $v0, 4
	la $a0, message_4
	syscall
			
	li $v0, 5
	syscall
	move $t2, $v0
		
	#` ------
	
	beq $t2, 0, add_numbers
	beq $t2, 1, sub_numbers
	j else		

add_numbers:
	add $s0, $t0, $t1
	j exit

sub_numbers:
	sub $s0, $t0, $t1
	j exit
else:
	li $v0, 4
	la $a0, message_5
	syscall
	
	j end

print_result:
	li $v0, 4
	la $a0, message_1
	syscall
	
	li $v0, 1
	move $a0, $s0	
	syscall
		
	jr $ra
			
exit: 
	jal print_result
	
	j end

end:
	li $v0, 10
	syscall
	
	
	