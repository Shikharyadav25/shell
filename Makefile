# Makefile for the littleshell project

CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -Wno-unused-parameter -Wno-unused-variable -Wno-unused-but-set-variable
TARGET = littleshell

all: $(TARGET)

$(TARGET): littleshell.o
	$(CC) $(CFLAGS) -o $(TARGET) littleshell.o

littleshell.o: littleshell.c
	$(CC) $(CFLAGS) -c littleshell.c

clean:
	rm -f *.o $(TARGET)