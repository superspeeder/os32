.PHONY: all

%.o: %.asm
	nasm -f elf32 $< -o $@

all: src/asm/header.o src/asm/entry.o src/asm/interrupts.o
	zig build

