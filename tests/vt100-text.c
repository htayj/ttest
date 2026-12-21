/* Exercise the observer without any simulator code, firmware or display. */
#include <assert.h>
#include "../nix/vt100-text.h"

static const char nonce[] = "0123456789abcdef\n";

static void request(const char *value)
{
    FILE *out = fopen("text.request", "wx");
    assert(out && fputs(value, out) >= 0 && fclose(out) == 0);
}

static void frame(int width, int hz, int scroll, int lines, unsigned attr, unsigned char cell)
{
    unsigned char cells[132] = {0};
    int last = width == 132 ? 131 : 79;
    text_begin(width, hz, scroll);
    for (int row = 0; row < lines; row++) {
        cells[0] = 'A' + row;
        cells[last] = cell;
        text_line(row, attr, cells);
        assert(cells[0] == 'A' + row && cells[last] == cell);
    }
    text_end();
}

static void result(int width)
{
    char raw[sizeof text_frame + 1];
    FILE *in = fopen("text.screen", "r");
    assert(in && fread(raw, 1, sizeof raw, in) == (size_t)(width ? 17 + 24 * (width + 1) : 17));
    assert(!memcmp(raw, nonce, 17));
    if (width)
        for (int row = 0; row < 24; row++) {
            char *line = raw + 17 + row * (width + 1);
            assert(line[0] == 'A' + row && line[width - 1] == '~' && line[width] == '\n');
            for (int col = 1; col < width - 1; col++)
                assert(line[col] == ' ');
        }
    fclose(in);
    assert(access("text.request", F_OK) && access("text.screen.part", F_OK));
    assert(!unlink("text.screen"));
}

int main(void)
{
    char *dir = getcwd(NULL, 0);
    assert(dir && !setenv("XDG_RUNTIME_DIR", dir, 1));
    free(dir);
    unsetenv("TTEST_VT100_TEXT");
    text_init();
    assert(text_root == -1);
    setenv("TTEST_VT100_TEXT", "1", 1);
    assert(!chmod(".", 0755));
    text_init();
    assert(text_root == -1);
    assert(!chmod(".", 0700));
    text_init();
    assert(text_root >= 0);
    frame(80, 60, 0, 24, 0x60, '~');
    assert(access("text.screen", F_OK));
    request("invalid nonce!!!\n");
    for (int i = 0; i < 2; i++)
        frame(80, 60, 0, 24, 0x60, '~');
    assert(access("text.screen", F_OK) && !unlink("text.request"));
    request(nonce);
    frame(80, 60, 0, 24, 0x60, '!');
    frame(80, 60, 0, 25, 0xe0, '~');
    assert(access("text.screen", F_OK));
    frame(80, 60, 0, 25, 0x60, 0x80 | '~');
    result(80);
    request(nonce);
    frame(80, 60, 0, 24, 0x60, '~');
    frame(132, 60, 0, 24, 0x60, '~');
    assert(access("text.screen", F_OK));
    frame(132, 60, 0, 24, 0x60, 0x80 | '~');
    result(132);
    int rejected[][6] = {
        {131,60,0,24,0x60,0}, {133,60,0,24,0x60,0}, {132,60,0,24,0x60,1},
        {132,60,0,23,0x60,0}, {132,60,0,24,0x40,0}, {132,60,1,24,0x60,0}, {80,50,0,24,0x60,0}, {80,60,1,24,0x60,0},
        {80,60,0,23,0x60,0}, {80,60,0,24,0x40,0}, {80,60,0,24,0x20,0},
        {80,60,0,24,0,0}, {80,60,0,24,0x60,1}, {80,60,0,24,0x60,0xff}
    };
    for (size_t i = 0; i < sizeof rejected / sizeof rejected[0]; i++) {
        int *p = rejected[i];
        request(nonce);
        for (int n = 0; n < 2; n++)
            frame(p[0], p[1], p[2], p[3], p[4], p[5]);
        result(0);
    }
    close(text_root);
    return 0;
}
