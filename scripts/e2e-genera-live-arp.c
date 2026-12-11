#include "e2e-arp-verify.c"
#include <stdio.h>

/* The final exec inherits only stdio. Move the unnamed record off stdin
   before the common shim constructor validates and adopts its descriptor. */
__attribute__((constructor(101))) static void adopt_record_stdin(void) {
    int fd = fcntl(STDIN_FILENO, F_DUPFD_CLOEXEC, 3);
    int input = open("/dev/null", O_RDONLY | O_CLOEXEC);
    char number[32];
    if (fd < 0 || input < 0 || dup2(input, STDIN_FILENO) != STDIN_FILENO ||
        snprintf(number, sizeof(number), "%d", fd) <= 0 ||
        setenv("TTEST_ARP_RECORD_FD", number, 1)) _exit(70);
    close(input);
}
