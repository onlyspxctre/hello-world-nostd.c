# Hello World in C (no std)

Example of a "Hello world" program that depends on nothing but the Linux kernel: no C standard library, no C runtime. We wrote our own miniaturized standard library in Assembly that does nothing more than accomplish our goal.

The binary itself is aggressively optimized for size with -Oz, LTO, and a bunch of linker optimizations. The result is a **2.9K**, **statically-linked** binary.

## why did you do this

Its cool

## LICENSE

This shit is licensed under [The Unlicense](LICENSE).
