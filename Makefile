CC = gcc
CFLAGS = -Wall -ansi -pedantic

hello : hello.o
	$(CC) -g -o hello hello.o

hello.o : hello.c
	$(CC) -Wall -ansi -pedantic -g -c -o hello.o hello.c

test : hello
	@echo "Testing hello..."
	@./hello
	@echo "done."

clean : 
	rm -f hello hello.o

.PHONY: clean