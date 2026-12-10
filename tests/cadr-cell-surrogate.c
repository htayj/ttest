#define _GNU_SOURCE
#include <dirent.h>
#include <stdlib.h>
#include <unistd.h>

int main(int argc, char **argv) {
    DIR *directory = opendir("/proc/self/fd");
    if (!directory || argc < 2) return 1;
    struct dirent *entry;
    while ((entry = readdir(directory))) {
        char *end;
        long fd = strtol(entry->d_name, &end, 10);
        if (!*end && fd > 2 && fd != dirfd(directory)) return 1;
    }
    closedir(directory);
    execv(argv[1], argv + 1);
    return 1;
}
