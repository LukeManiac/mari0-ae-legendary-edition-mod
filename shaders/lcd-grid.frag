/*
    LCD grid
    A handheld screen: every game pixel is its own little cell with dark gaps
    between them and faint red, green and blue stripes inside. Slightly washed
    out, like a backlight-less LCD in daylight.
*/

extern vec2 inputSize;

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    vec2 p = uv * inputSize;
    vec2 cell = floor(p);
    vec2 f = fract(p);

    // each cell shows one flat colour
    vec3 col = Texel(tex, (cell + 0.5) / inputSize).rgb;

    // gaps between the cells
    vec2 e = min(f, 1.0 - f);
    float inside = smoothstep(0.0, 0.2, e.x) * smoothstep(0.0, 0.2, e.y);
    col *= mix(0.7, 1.0, inside);

    // subpixel stripes
    vec3 stripe = vec3(step(f.x, 0.3333), step(0.3333, f.x) * step(f.x, 0.6667), step(0.6667, f.x));
    col *= 0.9 + 0.2 * stripe;

    // washed out, lifted blacks, a faint green-grey cast
    float lum = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(vec3(lum), col, 0.88);
    col = col * 0.92 + 0.05;
    col *= vec3(0.96, 1.0, 0.96);

    return vec4(clamp(col, 0.0, 1.0), 1.0);
}