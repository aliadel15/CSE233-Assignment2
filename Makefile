# Compiler
CC = gcc

# Targets
all: fork_process output_program simple_program

# 1. Compile Fork Example
fork_process: fork_process.c
	$(CC) fork_process.c -o fork_process

# 2. Compile Linker Example
output_program: file1.c file2.c
	$(CC) file1.c file2.c -o output_program

# 3. Compile Loader Example
simple_program: simple_program.c
	$(CC) simple_program.c -o simple_program

# Run all programs
run: all
	@echo "--- Running Fork Process ---"
	./fork_process
	@echo "--- Running Linker Example ---"
	./output_program
	@echo "--- Running Simple Program ---"
	./simple_program

# Clean up files
clean:
	rm -f fork_process output_program simple_program
