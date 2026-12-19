/*
    Rain on glass
    A fogged, slightly blurry window. Drops of different sizes slide down it
    and clear streaks behind them; through each drop the picture is flipped
    and magnified like a tiny lens.
*/

extern vec2 inputSize;
extern float time;

float hash(vec2 p)
{
    p = fract(p * vec2(123.34, 345.45));
    p += dot(p, p + 34.345);
    return fract(p.x * p.y);
}

// returns (uv offset through the drop, how clear the glass is here, highlight)
vec4 dropLayer(vec2 uv, float scale, float t, float seed)
{
    float aspect = inputSize.x / inputSize.y;
    vec2 g = vec2(uv.x * scale * aspect, uv.y * scale);

    // every column of cells slides down at its own speed
    float column = floor(g.x);
    float speed = 0.12 + 0.28 * hash(vec2(column, seed));
    g.y -= t * speed;

    vec2 id = floor(g);
    vec2 f = fract(g);

    float r1 = hash(id + seed);
    float r2 = hash(id + seed + 1.7);
    float r3 = hash(id + seed + 3.1);
    float exists = step(0.5, r1);

    float rad = 0.10 + 0.07 * hash(id + seed + 5.3);
    vec2 pos = vec2(0.25 + 0.5 * r2, 0.3 + 0.45 * r3);
    pos.x += 0.05 * sin(f.y * 9.0 + r2 * 6.2832);

    vec2 d = f - pos;
    float len = length(d);
    float drop = (1.0 - smoothstep(rad * 0.55, rad, len)) * exists;

    // the clear streak above the drop
    float trail = (1.0 - smoothstep(0.0, 0.035, abs(d.x))) * step(f.y, pos.y) * (f.y / pos.y) * exists * 0.6;

    vec2 off = -d * drop * vec2(2.0 / (scale * aspect), 2.0 / scale);
    float spec = (1.0 - smoothstep(0.0, rad * 0.45, length(d - vec2(-0.3, -0.3) * rad))) * drop;

    return vec4(off, max(drop, trail), spec);
}

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    float t = mod(time, 1000.0);

    vec4 a = dropLayer(uv, 9.0, t, 1.0);
    vec4 b = dropLayer(uv + 0.37, 15.0, t * 1.3, 7.0);
    vec2 off = a.xy + b.xy;
    float clear = clamp(max(a.z, b.z) * 1.2, 0.0, 1.0);
    float spec = max(a.w, b.w);

    // fogged glass: a soft blur everywhere the glass isn't clear
    vec2 px = 1.0 / inputSize;
    vec3 blur = vec3(0.0);
    for (int i = -1; i <= 1; i++)
    {
        for (int j = -1; j <= 1; j++)
        {
            blur += Texel(tex, uv + vec2(float(i), float(j)) * px * 2.0).rgb;
        }
    }
    blur /= 9.0;

    vec3 sharp = Texel(tex, clamp(uv + off, 0.0, 1.0)).rgb;
    vec3 col = mix(blur * 0.85 + vec3(0.02, 0.03, 0.05), sharp, clear);
    col += spec * 0.35;
    col *= vec3(0.94, 0.98, 1.04);

    return vec4(clamp(col, 0.0, 1.0), 1.0);
}