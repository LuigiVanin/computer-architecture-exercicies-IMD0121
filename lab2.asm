	.data
	# Everuthing that comes after the ".data" marker until the ".text" marker refers to the data values from the cpu
	
	nums: .byte 4,3,2,1
	      .half 8,7,6,5
	      .word 1,2,3,4
	      
	letters: .asciiz "EFG"
	
	pal: .word 9
	
	message: .asciiz "Hello, World!\n"
	
	.text
	.globl main

main:
	li $v0, 4
	la $a0, message    # Load from address (the syscall knows how to handle ascii strings(?))
	syscall

	li $v0, 4
	la $a0, letters    # Load from address (the syscall knows how to handle ascii strings(?))
	syscall
			
	li $v0, 1
	lw $a0, pal        # Load the WORD (value) from pal - usage of LW instead of lA
	syscall