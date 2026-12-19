/*
    Pencil sketch
    Ink-grey outlines, crosshatching that gets denser in the dark parts, and a
    faint colour wash on grainy paper. The lines redraw themselves a few times
    a second, so it looks hand drawn.
*/

extern vec2 inputSize;
extern vec2 outputSize;
extern float time;

float hash(vec2 p)
{
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

float lumAt(Image tex, vec2 u)
{
    return dot(Texel(tex, u).rgb, vec3(0.299, 0.587, 0.114));
}

// a set of parallel lines; amount is how much of each gap is inked (0 to 1)
float hatch(vec2 p, float angle, float spacing, float amount)
{
    float v = (p.x * cos(angle) + p.y * sin(angle)) / spacing;
    float d = abs(fract(v) - 0.5);
    float line = 1.0 - smoothstep(amount * 0.5, amount * 0.5 + 0.12, d);
    return line * smoothstep(0.0, 0.08, amount);
}

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    float t = mod(time, 1000.0);
    vec2 px = 1.0 / inputSize;

    // the hand-drawn "boil": the picture shifts a hair every frame of an 8 fps loop
    float boil = floor(t * 8.0);
    vec2 jit = (vec2(hash(vec2(boil, 1.0)), hash(vec2(boil, 2.0))) - 0.5) * px * 0.6;
    vec2 u = uv + jit;

    // outlines (Sobel)
    float tl = lumAt(tex, u + vec2(-1.0, -1.0) * px);
    float tc = lumAt(tex, u + vec2(0.0, -1.0) * px);
    float tr = lumAt(tex, u + vec2(1.0, -1.0) * px);
    float ml = lumAt(tex, u + vec2(-1.0, 0.0) * px);
    float mr = lumAt(tex, u + vec2(1.0, 0.0) * px);
    float bl = lumAt(tex, u + vec2(-1.0, 1.0) * px);
    float bc = lumAt(tex, u + vec2(0.0, 1.0) * px);
    float br = lumAt(tex, u + vec2(1.0, 1.0) * px);
    float gx = -tl - 2.0 * ml - bl + tr + 2.0 * mr + br;
    float gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br;
    float edge = clamp(length(vec2(gx, gy)) * 2.2, 0.0, 1.0);

    vec3 col = Texel(tex, uv).rgb;
    float lum = dot(col, vec3(0.299, 0.587, 0.114));

    // crosshatching: more layers the darker it is
    vec2 hp = uv * inputSize + jit * inputSize * 4.0;
    float dark1 = 1.0 - smoothstep(0.45, 0.85, lum);
    float dark2 = 1.0 - smoothstep(0.30, 0.60, lum);
    float dark3 = 1.0 - smoothstep(0.12, 0.35, lum);
    float h1 = hatch(hp, 0.785, 3.0, dark1 * 0.7);
    float h2 = hatch(hp, 2.356, 3.0, dark2 * 0.7);
    float h3 = hatch(hp, 0.2, 2.5, dark3 * 0.8);
    float ink = 1.0 - (1.0 - h1) * (1.0 - h2) * (1.0 - h3);

    // paper with grain, and a faint colour wash
    float grain = hash(uv * outputSize);
    vec3 paper = vec3(0.94, 0.91, 0.83) * (0.94 + 0.06 * grain);
    vec3 wash = mix(vec3(lum), col, 0.5);
    vec3 base = paper * mix(vec3(1.0), wash * 1.15 + 0.1, 0.45);

    float inkTotal = clamp(ink * 0.75 + edge * 0.9, 0.0, 1.0);
    vec3 pencil = vec3(0.16, 0.16, 0.2);
    vec3 result = mix(base, pencil, inkTotal * (0.7 + 0.3 * hash(uv * outputSize + 7.0)));

    return vec4(clamp(result, 0.0, 1.0), 1.0);
}