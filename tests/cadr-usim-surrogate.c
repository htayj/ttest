#define _GNU_SOURCE
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include "usim-keys.h"

__attribute__((used)) static const char keys[] = USIM_KEYS;

int main(int argc, char **argv) {
    const char *slash = argc == 3 ? strrchr(argv[2], '/') : NULL;
    char disk[4096];
    if (!slash || strcmp(argv[1], "-c") || !keys[0]) return 64;
    int size = snprintf(disk, sizeof disk, "%.*s/disk-sys-303-0.img", (int)(slash - argv[2]), argv[2]);
    if (size < 0 || size >= (int)sizeof disk) return 64;
    execl(USIM_CORE, USIM_CORE, "--noinform", "--disable-debugger", "--script", disk, argv[2], (char *)0);
    return 70;
}
