/* Optional observer for the flat simulator. The video circuit has already
   walked the display list and padded each visible row before draw_line.
   Copy its input only, without touching the firmware, UART, or renderer.
   The caller arms a new request in the private runtime after a CPR fence. */
#include <ctype.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

static int text_root = -1, text_pending, text_rows, text_columns, text_valid;
static char text_frame[17 + 24 * 133], text_previous[sizeof text_frame];
static size_t text_previous_size;

static void text_init(void)
{
  const char *enabled = getenv("TTEST_VT100_TEXT");
  const char *root = getenv("XDG_RUNTIME_DIR");
  struct stat st;
  if (text_root >= 0 || !enabled || strcmp(enabled, "1") || !root || root[0] != '/')
    return;
  int fd = open(root, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
  if (fd < 0)
    return;
  if (fstat(fd, &st) || st.st_uid != getuid() || (st.st_mode & 0777) != 0700) {
    close(fd);
    return;
  }
  text_root = fd;
}

static void text_begin(int width, int hz, int scroll)
{
  if (text_root < 0)
    return;
  text_pending = 0;
  int fd = openat(text_root, "text.request", O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC);
  if (fd < 0) {
    text_previous_size = 0;
    return;
  }
  struct stat st;
  int ok = !fstat(fd, &st) && S_ISREG(st.st_mode) && st.st_uid == getuid()
           && st.st_size == 17 && read(fd, text_frame, 17) == 17;
  close(fd);
  if (!ok || text_frame[16] != '\n')
    return;
  for (int i = 0; i < 16; i++)
    if (!isxdigit((unsigned char)text_frame[i]))
      return;
  text_pending = 1;
  text_rows = 0;
  text_columns = width;
  text_valid = (width == 80 || width == 132) && hz == 60 && scroll == 0;
}

static void text_line(int row, unsigned attr, const unsigned char *cells)
{
  /* The extra row is outside the viewport when scrolling is idle. */
  if (!text_pending || !text_valid || row == 24)
    return;
  if (row != text_rows || row >= 24 || (attr & 0x60) != 0x60) {
    text_valid = 0;
    return;
  }
  char *out = text_frame + 17 + row * (text_columns + 1);
  for (int i = 0; i < text_columns; i++) {
    /* The base board uses bit 7 for the attribute and cursor. ROM
       character zero is blank. Reject graphics, pound and DEL. */
    unsigned code = cells[i] & 0x7f;
    if ((code && code < 32) || code == 127) {
      text_valid = 0;
      return;
    }
    out[i] = code ? (char)code : ' ';
  }
  out[text_columns] = '\n';
  text_rows++;
}

static void text_end(void)
{
  if (!text_pending)
    return;
  text_pending = 0;
  /* Require two complete, identical refreshes with the same nonce.
     A stable refusal contains only the nonce and cannot pass as a grid. */
  size_t size = 17;
  if (text_valid && text_rows == 24)
    size += 24 * (text_columns + 1);
  if (text_previous_size != size || memcmp(text_previous, text_frame, size)) {
    memcpy(text_previous, text_frame, size);
    text_previous_size = size;
    return;
  }
  text_previous_size = 0;
  int fd = openat(text_root, "text.screen.part", O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
  if (fd < 0)
    return;
  ssize_t written = write(fd, text_frame, size);
  if (close(fd) || written != (ssize_t)size || unlinkat(text_root, "text.request", 0))
    return;
  renameat(text_root, "text.screen.part", text_root, "text.screen");
}
