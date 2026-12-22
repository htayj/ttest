#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ft2build.h>
#include FT_FREETYPE_H

static void fail(const char *message)
{
    fprintf(stderr, "%s\n", message);
    exit(EXIT_FAILURE);
}

static unsigned long number(const char *text, int base, unsigned long max)
{
    char *end;
    errno = 0;
    unsigned long value = strtoul(text, &end, base);
    if (errno || end == text || *end || value > max)
        fail("Invalid raster argument");
    return value;
}

int main(int argc, char **argv)
{
    FT_Library library;
    FT_Int major, minor, patch;
    if (FT_Init_FreeType(&library)) fail("Cannot initialize FreeType");
    FT_Library_Version(library, &major, &minor, &patch);
    if (argc == 2 && !strcmp(argv[1], "--version")) {
        printf("%d.%d.%d\n", major, minor, patch);
    } else {
        int gray = argc == 13 && !strcmp(argv[7], "--gray-size");
        int scaled = gray || (argc == 13 && !strcmp(argv[7], "--char-size"));
        if (argc != 7 && !scaled)
            fail("Usage: ttest-e2e-glyph-raster FONT POINTS DPI LOAD-FLAGS CODEPOINT-HEX OUTPUT [--char-size|--gray-size X-POINTS Y-POINTS WIDTH HEIGHT BASELINE]");
        FT_Face face;
        FT_F26Dot6 points = number(argv[2], 10, 96) * 64;
        FT_UInt dpi = number(argv[3], 10, 600);
        FT_Int32 flags = number(argv[4], 10, 0x7fffffff);
        FT_ULong code = number(argv[5], 16, 0x10ffff);
        FT_F26Dot6 x_points = scaled ? number(argv[8], 10, 96) * 64 : 0;
        FT_F26Dot6 y_points = scaled ? (FT_F26Dot6)number(argv[9], 10, 96) * 64 : points;
        unsigned int width = scaled ? number(argv[10], 10, 1024) : 0;
        unsigned int height = scaled ? number(argv[11], 10, 1024) : 0;
        int baseline = scaled ? number(argv[12], 10, height) : 0;
        if (scaled && (!x_points || !y_points || !width || !height || !baseline))
            fail("Invalid char size or canvas");
        if (!points || !dpi || FT_New_Face(library, argv[1], 0, &face) ||
            FT_Select_Charmap(face, FT_ENCODING_UNICODE) || FT_Set_Char_Size(face, x_points, y_points, dpi, dpi))
            fail("Cannot configure FreeType face");
        FT_UInt index = FT_Get_Char_Index(face, code);
        if (!index || FT_Load_Glyph(face, index, flags) ||
            FT_Render_Glyph(face->glyph, gray ? FT_RENDER_MODE_NORMAL : FT_RENDER_MODE_MONO))
            fail("Cannot rasterize glyph");
        FT_GlyphSlot glyph = face->glyph;
        FT_Bitmap *bitmap = &glyph->bitmap;
        if (bitmap->pixel_mode != (gray ? FT_PIXEL_MODE_GRAY : FT_PIXEL_MODE_MONO) ||
            (gray && bitmap->num_grays != 256) || !bitmap->width || !bitmap->rows || bitmap->pitch <= 0)
            fail("Unexpected glyph bitmap format");
        if (!scaled) {
            width = bitmap->width;
            height = bitmap->rows;
        }
        long left = scaled ? glyph->bitmap_left : 0;
        long top = scaled ? (long)baseline - glyph->bitmap_top : 0;
        if (left < 0 || top < 0 || left + bitmap->width > width || top + bitmap->rows > height)
            fail("Glyph bitmap overhangs the canvas");
        FILE *output = fopen(argv[6], "wbx");
        if (!output) fail("Cannot create glyph file");
        fprintf(output, gray ? "P5\n%u %u\n255\n" : "P1\n%u %u\n", width, height);
        for (long y = 0; y < height; y++) {
            const unsigned char *row = (y >= top && y - top < bitmap->rows)
                ? bitmap->buffer + (size_t)(y - top) * bitmap->pitch : NULL;
            for (long x = 0; x < width; x++) {
                long bx = x - left;
                int inside = row && bx >= 0 && bx < bitmap->width;
                if (gray)
                    fputc(inside ? row[bx] : 0, output);
                else
                    fputc(inside && (row[bx / 8] & (0x80 >> (bx % 8))) ? '1' : '0', output);
            }
            if (!gray) fputc('\n', output);
        }
        if (ferror(output) || fclose(output)) fail("Cannot write glyph file");
        printf("(:bitmap-left %d :bitmap-top %d :size (%u %u) :ascender %ld :descender %ld :advance-26-6 %ld)\n",
               glyph->bitmap_left, glyph->bitmap_top, width, height,
               face->size->metrics.ascender / 64, face->size->metrics.descender / 64, glyph->advance.x);
        FT_Done_Face(face);
    }
    FT_Done_FreeType(library);
    return ferror(stdout) || fflush(stdout) ? EXIT_FAILURE : EXIT_SUCCESS;
}
