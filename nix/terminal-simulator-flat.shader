#version 120

uniform vec2 resolution;
uniform sampler2D tex;

const vec2 raster = vec2 (810.0, 490.0);

void main (void)
{
  vec2 texel = floor (gl_FragCoord.xy * raster / resolution);
  texel.y = raster.y - 1.0 - texel.y;
  gl_FragColor = vec4 (texture2D (tex, (texel + vec2 (0.5)) / raster).rgb, 1.0);
}
