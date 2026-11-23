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
        if (argc != 7) fail("Usage: ttest-e2e-glyph-raster FONT POINTS DPI LOAD-FLAGS CODEPOINT-HEX PBM");
        FT_Face face;
        FT_F26Dot6 points = number(argv[2], 10, 96) * 64;
        FT_UInt dpi = number(argv[3], 10, 600);
        FT_Int32 flags = number(argv[4], 10, 0x7fffffff);
        FT_ULong code = number(argv[5], 16, 0x10ffff);
        if (!points || !dpi || FT_New_Face(library, argv[1], 0, &face) ||
            FT_Select_Charmap(face, FT_ENCODING_UNICODE) || FT_Set_Char_Size(face, 0, points, dpi, dpi))
            fail("Cannot configure FreeType face");
        FT_UInt index = FT_Get_Char_Index(face, code);
        if (!index || FT_Load_Glyph(face, index, flags) || FT_Render_Glyph(face->glyph, FT_RENDER_MODE_MONO))
            fail("Cannot rasterize glyph");
        FT_GlyphSlot glyph = face->glyph;
        FT_Bitmap *bitmap = &glyph->bitmap;
        if (bitmap->pixel_mode != FT_PIXEL_MODE_MONO || !bitmap->width || !bitmap->rows || bitmap->pitch <= 0)
            fail("Expected a nonempty top-down mono bitmap");
        FILE *pbm = fopen(argv[6], "wx");
        if (!pbm) fail("Cannot create PBM");
        fprintf(pbm, "P1\n%u %u\n", bitmap->width, bitmap->rows);
        for (unsigned int y = 0; y < bitmap->rows; y++) {
            const unsigned char *row = bitmap->buffer + (size_t)y * bitmap->pitch;
            for (unsigned int x = 0; x < bitmap->width; x++)
                fputc((row[x / 8] & (0x80 >> (x % 8))) ? '1' : '0', pbm);
            fputc('\n', pbm);
        }
        if (ferror(pbm) || fclose(pbm)) fail("Cannot write PBM");
        printf("(:bitmap-left %d :bitmap-top %d :size (%u %u) :ascender %ld :descender %ld :advance-26-6 %ld)\n",
               glyph->bitmap_left, glyph->bitmap_top, bitmap->width, bitmap->rows,
               face->size->metrics.ascender / 64, face->size->metrics.descender / 64, glyph->advance.x);
        FT_Done_Face(face);
    }
    FT_Done_FreeType(library);
    return ferror(stdout) || fflush(stdout) ? EXIT_FAILURE : EXIT_SUCCESS;
}
