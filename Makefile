# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -Werror -Wpedantic

# Targets and cleanup command for Unix-like systems
TARGET = main
FIRST_TEST_TARGET = test
SECOND_TEST_TARGET = test2
LIB_TARGET = src/aheap.c
RM_CMD = rm -rf

# Source files
SRC = main.c
FIRST_TEST_SRC = Test/files/test.c
SECOND_TEST_SRC = Test/files/test2.c

# 1. Default target ("make") - Compiles the normal program
all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

# 2. Test target ("make test") - Compiles the test files
test: $(FIRST_TEST_TARGET)

$(FIRST_TEST_TARGET): $(FIRST_TEST_SRC)
	$(CC) $(CFLAGS) $(FIRST_TEST_SRC) $(LIB_TARGET) -o $(FIRST_TEST_TARGET)

test2: $(SECOND_TEST_TARGET)
$(SECOND_TEST_TARGET): $(SECOND_TEST_SRC)
	$(CC) $(CFLAGS) $(SECOND_TEST_SRC) $(LIB_TARGET) -o $(SECOND_TEST_TARGET)

# 3. Remove normal executables ("make rm")
rm:
	$(RM_CMD) $(TARGET)

# 4. Remove test executables ("make rm-test")
rm-first-test:
	$(RM_CMD) $(FIRST_TEST_TARGET)

rm-second-test:
	$(RM_CMD) $(SECOND_TEST_TARGET)