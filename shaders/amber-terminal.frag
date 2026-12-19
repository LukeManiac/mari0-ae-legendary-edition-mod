/*
    Amber terminal
    A single-colour amber phosphor monitor: dark brown to bright amber, a soft
    glow, scanlines, a little noise and a very slight flicker.
*/

extern vec2 inputSize;
extern vec2 outputSize;
extern float time;

float hash(vec2 p)
{
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    float t = mod(time, 1000.0);
    vec2 px = 1.0 / inputSize;

    vec3 c = Texel(tex, uv).rgb;
    float lum = dot(c, vec3(0.299, 0.587, 0.114));

    // phosphor glow: a wide blur added back on top
    float glow = 0.0;
    for (int i = -2; i <= 2; i++)
    {
        for (int j = -2; j <= 2; j++)
        {
            vec3 s = Texel(tex, uv + vec2(float(i), float(j)) * px * 1.5).rgb;
            glow += dot(s, vec3(0.299, 0.587, 0.114));
        }
    }
    glow /= 25.0;

    float l = clamp(pow(lum, 0.9) + glow * 0.25, 0.0, 1.0);

    vec3 amber = vec3(1.0, 0.62, 0.12);
    vec3 col = mix(vec3(0.05, 0.015, 0.0), amber, l);
    col = mix(col, vec3(1.0, 0.85, 0.5), smoothstep(0.85, 1.0, l) * 0.6);

    // scanlines
    col *= 0.9 + 0.1 * sin(uv.y * inputSize.y * 6.2832);

    // noise and a slight flicker
    col += (hash(uv * outputSize + floor(t * 24.0)) - 0.5) * 0.04;
    col *= 0.985 + 0.015 * sin(t * 90.0);

    vec2 d = uv - 0.5;
    col *= 1.0 - 0.7 * dot(d, d);

    return vec4(clamp(col, 0.0, 1.0), 1.0);
}