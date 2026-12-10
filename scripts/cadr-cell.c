#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/landlock.h>
#include <sched.h>
#include <linux/audit.h>
#include <linux/filter.h>
#include <linux/seccomp.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <sys/prctl.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <unistd.h>

static void path_rule(int rules, const char *path, uint64_t rights) {
    int fd = open(path, O_PATH | O_CLOEXEC);
    struct landlock_path_beneath_attr rule = { .parent_fd = fd, .allowed_access = rights };
    if (fd < 0 || syscall(SYS_landlock_add_rule, rules, LANDLOCK_RULE_PATH_BENEATH, &rule, 0)) _exit(70);
    close(fd);
}

static void port_rule(int rules, int port, uint64_t rights) {
    struct landlock_net_port_attr rule = { .port = port, .allowed_access = rights };
    if (syscall(SYS_landlock_add_rule, rules, LANDLOCK_RULE_NET_PORT, &rule, 0)) _exit(70);
}

static void confine(void) {
    uint64_t read = LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_READ_DIR;
    uint64_t fs = (LANDLOCK_ACCESS_FS_RESOLVE_UNIX << 1) - 1;
    struct landlock_ruleset_attr attr = { .handled_access_fs = fs,
        .handled_access_net = LANDLOCK_ACCESS_NET_BIND_TCP | LANDLOCK_ACCESS_NET_CONNECT_TCP |
                              LANDLOCK_ACCESS_NET_BIND_UDP | LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP,
        .scoped = LANDLOCK_SCOPE_ABSTRACT_UNIX_SOCKET | LANDLOCK_SCOPE_SIGNAL };
    int rules = syscall(SYS_landlock_create_ruleset, &attr, sizeof(attr), 0);
    if (rules < 0) _exit(70);
    path_rule(rules, "/nix/store", read | LANDLOCK_ACCESS_FS_EXECUTE);
    path_rule(rules, "/etc/hosts", LANDLOCK_ACCESS_FS_READ_FILE);
    path_rule(rules, "/etc/nsswitch.conf", LANDLOCK_ACCESS_FS_READ_FILE);
    path_rule(rules, "/dev", read);
    path_rule(rules, "/sys", read);
    path_rule(rules, "/proc/self", read);
    path_rule(rules, ".", fs & ~(LANDLOCK_ACCESS_FS_RESOLVE_UNIX | LANDLOCK_ACCESS_FS_IOCTL_DEV |
                                 LANDLOCK_ACCESS_FS_MAKE_BLOCK | LANDLOCK_ACCESS_FS_MAKE_CHAR));
    path_rule(rules, "/tmp/.X11-unix", LANDLOCK_ACCESS_FS_RESOLVE_UNIX);
    port_rule(rules, 21105, LANDLOCK_ACCESS_NET_BIND_UDP);
    port_rule(rules, 21104, LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP);
    if (syscall(SYS_landlock_restrict_self, rules, 0)) _exit(70);
    close(rules);
}

#if defined(__x86_64__) && !defined(__ILP32__)
#define NATIVE_ARCH AUDIT_ARCH_X86_64
#elif defined(__aarch64__)
#define NATIVE_ARCH AUDIT_ARCH_AARCH64
#else
#error unsupported cell architecture
#endif
#define DENY(e) BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ERRNO | (e))
#define BLOCK(n) BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, SYS_##n, 0, 1), DENY(EPERM)
#define LOAD(f) BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, f))
#define ALLOW BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW)

static void filter(void) {
    struct sock_filter instructions[] = {
        LOAD(arch), BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, NATIVE_ARCH, 1, 0),
        BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_KILL_PROCESS), LOAD(nr),
        BPF_JUMP(BPF_JMP | BPF_JGE | BPF_K, 0x40000000, 0, 1), DENY(EPERM),
        BLOCK(ptrace), BLOCK(process_vm_readv), BLOCK(process_vm_writev), BLOCK(pidfd_open),
        BLOCK(pidfd_getfd), BLOCK(setns), BLOCK(unshare), BLOCK(mount), BLOCK(umount2),
        BLOCK(fsconfig), BLOCK(fsopen), BLOCK(fsmount), BLOCK(fspick), BLOCK(move_mount),
        BLOCK(open_tree), BLOCK(mount_setattr), BLOCK(pivot_root),
#ifdef SYS_open_tree_attr
        BLOCK(open_tree_attr),
#endif
#ifdef SYS_statmount
        BLOCK(statmount), BLOCK(listmount),
#endif
        BLOCK(io_uring_setup), BLOCK(io_uring_enter),
        BLOCK(io_uring_register), BLOCK(bpf), BLOCK(open_by_handle_at), BLOCK(userfaultfd),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, SYS_clone3, 0, 1), DENY(ENOSYS),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, SYS_clone, 0, 4), LOAD(args[0]),
        BPF_JUMP(BPF_JMP | BPF_JSET | BPF_K, CLONE_NEWNS | CLONE_NEWCGROUP | CLONE_NEWUTS |
                 CLONE_NEWIPC | CLONE_NEWUSER | CLONE_NEWPID | CLONE_NEWNET | CLONE_NEWTIME, 0, 1),
        DENY(EPERM), ALLOW,
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, SYS_socket, 0, 11), LOAD(args[0]),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, AF_UNIX, 9, 0),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, AF_INET, 1, 0), DENY(EPERM), LOAD(args[1]),
        BPF_STMT(BPF_ALU | BPF_AND | BPF_K, 15), BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, SOCK_DGRAM, 1, 0),
        DENY(EPERM), LOAD(args[2]), BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, 0, 1, 0),
        BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, 17, 0, 1), ALLOW, DENY(EPERM)
    };
    struct sock_fprog program = { .len = sizeof(instructions)/sizeof(*instructions), .filter = instructions };
    if (prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &program)) _exit(70);
}

int main(int argc, char **argv) {
    if (argc < 2 || prctl(PR_GET_NO_NEW_PRIVS, 0, 0, 0, 0) != 1 || close_range(3, ~0U, 0)) return 70;
    confine();
    filter();
    execv(argv[1], argv + 1);
    return 70;
}
