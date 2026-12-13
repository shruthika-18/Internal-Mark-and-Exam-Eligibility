CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Wpedantic -O2 -Iinclude

APP_SRCS = src/main.c src/marks_input.c src/calculator.c src/reports.c src/storage.c src/ui_utils.c
TEST_SRCS = tests/test_runner.c src/marks_input.c src/calculator.c src/reports.c src/storage.c src/ui_utils.c

ifeq ($(OS),Windows_NT)
    EXE = c015_exam_system.exe
    TEST_EXE = test_runner.exe
else
    EXE = c015_exam_system
    TEST_EXE = test_runner
endif

all: $(EXE)

$(EXE): $(APP_SRCS) include/student.h
	$(CC) $(CFLAGS) $(APP_SRCS) -o $(EXE)

test: $(TEST_SRCS) include/student.h
	$(CC) $(CFLAGS) $(TEST_SRCS) -o $(TEST_EXE) -lm
	./$(TEST_EXE)

clean:
	rm -f $(EXE) $(TEST_EXE)

.PHONY: all test clean
