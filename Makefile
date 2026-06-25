.PHONY: all clean

all: main

main: main.o lib.o
	gcc -Oz -flto -fuse-ld=mold -nostdlib -ffunction-sections -fdata-sections -Wl,--gc-sections -fno-unroll-loops -fno-inline -fvisibility=hidden -s -o $@ $^

lib.o: lib.s
	gcc -Oz -ffreestanding -c -o $@ $<

main.o: main.c
	gcc -Oz -ffreestanding -c -o $@ $<

clean:
	rm -rf *.o
