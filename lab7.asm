	.data
	message_1: .asciiz "Hello, World!\n"
	message_2: .asciiz "\nCurrent:  "
	message_3: .asciiz "\n\nIndex: "
	message_4: .asciiz "\n\nThe array hame the same value on index: "

	array_1: .word 2,6,4,7,9
	array_2: .word 1,5,9,7,1
			
	.text
	.globl main

main:
	li $v0, 4
	la $a0, message_1
	syscall
	
	la $t0, array_1
	la $t1, array_2
	
	li $t2, 0 # Iteration counter
	li $s2, 5 # Iteration limit
		
	j iteration
	
iteration:
	beq $t2, $s2, end
	
	lw $s0, 0($t0)
	lw $s1, 0($t1)
	
	jal print_index
	
	move $t5, $s0
	jal print_current
	
	move $t5, $s1
	jal print_current
	
	beq $s0, $s1, result
	
	addi $t1, $t1, 4	
	addi $t0, $t0, 4
			
	addi $t2, $t2, 1
			
	j iteration
	
	
print_current:
	li $v0, 4
	la $a0, message_2
	syscall
	
	li $v0, 1
	move $a0, $t5
	syscall
	
	jr $ra
	
print_index:
	li $v0, 4
	la $a0, message_3
	syscall
	
	li $v0, 1
	move $a0, $t2
	syscall
	
	jr $ra

result:
	li $v0, 4
	la $a0, message_4
	syscall
		
	li $v0, 1
	move $a0, $t2
	syscall
	
	j end
		
end:
	li $v0, 10
	syscall
	