
# MIPS Assembly Labs 🖥️

A collection of MIPS assembly language exercises completed during my Computer Architecture class(IMD0121) using the MARS (MIPS Assembler and Runtime Simulator).

## Overview

These labs cover fundamental MIPS assembly concepts including:
- Basic arithmetic operations and register usage
- Data directives (`.byte`, `.half`, `.word`, `.asciiz`)
- System calls (syscalls) for I/O operations
- Control flow (jumps, branches, labels)
- Procedures and subroutines (`jal`, `jr`)
- Conditional branching (`beq`, `bne`)
- Array manipulation and memory addressing

## Lab Files

### Lab 1 - Register Arithmetic
**Statement:** Load two distinct, non-zero signed 32-bit integers into separate temporary registers (e.g., `$t0`, `$t1`). Calculate their sum and store the result in a third temporary register (e.g., `$t2`).

### Lab 2 - Data Directives
**Statement:** In the `.data` segment, define three symbolic variables named `val_byte`, `val_half`, and `val_word`. Initialize them using the `.byte`, `.half`, and `.word` directives, respectively, with non-zero values appropriate for their size.

### Lab 3 - Basic Console Output
**Statement:** Use MARS syscalls to print a null-terminated string message to the console. Immediately after the string, print the integer value **100** on a new line. *(HINT: This will require two separate syscalls.)*

### Lab 3.5 - User Input and Calculation
**Statement:** 
- **a)** Use MARS syscalls to prompt the user and read two signed 32-bit integers, storing them in separate registers.
- **b)** Calculate the **difference** between the first integer entered and the second integer entered.
- **c)** Print the resulting difference to the console.

### Lab 4 - Unconditional Jumps and Iteration
**Statement:** Initialize a register (e.g., `$s0`) to the value **10**. Implement a sequence of code using **five labeled sections (StepA through StepE)**. Use the **`j` (jump)** instruction to execute these steps sequentially (A → B → C → D → E). In each step (A-E), increment the initial register `$s0` by **1**.

### Lab 5 - Procedure Calls (Jump and Link)
**Statement:**
- Create a procedure labeled **`calculation_proc`** that accepts two integer values passed in **argument registers** (e.g., `$a0`, `$a1`), performs an arithmetic calculation (e.g., multiplication), and stores the result in a **return value register** (e.g., `$v0`).
- Create a procedure labeled **`print_result_proc`** that accepts a single integer value in an **argument register** (e.g., `$a0`) and prints it to the console using syscalls.
- In the main program, load two numbers, call `calculation_proc` using **`jal`**, and then use the return value from `$v0` as an argument to call `print_result_proc` using another **`jal`**.

### Lab 6 - Conditional Execution (If/Else Logic)
**Statement:** Implement a program that:
- **a)** Prompts the user and reads three 32-bit integers: `Operand1`, `Operand2`, and an `Operation_Code` (0 or 1).
- **b)** Uses **conditional branch instructions** (`beq`, `bne`, etc.) to check the `Operation_Code`.
- **c)** If `Operation_Code` is **0** (zero), calculate the **sum** (`Operand1 + Operand2`).
- **d)** If `Operation_Code` is **1** (one), calculate the **difference** (`Operand1 - Operand2`).
- **e)** Print the final result (sum or difference) to the console.

### Lab 7 - Array Iteration and Addressing
**Statement:**
- In the `.data` segment, define two arrays, `ArrayA` and `ArrayB`, using the `.word` directive, each containing at least five signed integers.
- Write a loop (using conditional branching) that iterates through **`ArrayA`**. In each iteration, print **both** the current **value** stored at that index and its corresponding **index number** (starting from 0) using MARS syscalls.
- The use of **base + offset addressing** (e.g., `lw $t0, 0($s1)`) is required for accessing array elements.

## Requirements

- [MARS MIPS Simulator](http://courses.missouristate.edu/kenvollmar/mars/) (version 4.5 or later)

## Usage

1. Open MARS simulator
2. Load any `.asm` file using File → Open
3. Assemble the program (F3 or Run → Assemble)
4. Run the program (F5 or Run → Go)

## License

MIT License - See [license.md](license.md) for details