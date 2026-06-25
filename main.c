#include "lib.h"

static const char *BUFFER = "Hello world!\n";
void _start(void) {
    write(1, BUFFER, strlen(BUFFER));
    exit();
}
