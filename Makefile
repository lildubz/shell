# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -g

# Target executable
TARGET = mysh

# Source file
SRC = mysh.c

# Default target to build the executable
all: $(TARGET)

# Rule to compile and link the source file into the final executable
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

# Clean up the executable
clean:
	rm -f $(TARGET)

# Rule for debugging: clean and recompile everything
debug: CFLAGS += -DDEBUG
debug: clean all

