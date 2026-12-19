/*
    Golden hour
    Low warm sunlight: amber highlights, deep rose shadows, a soft glow around
    the bright parts and a haze of light coming from the top right.
*/

extern vec2 inputSize;
extern float time;

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    float t = mod(time, 1000.0);
    float aspect = inputSize.x / inputSize.y;
    vec2 px = 1.0 / inputSize;

    vec3 col = Texel(tex, uv).rgb;
    float lum = dot(col, vec3(0.299, 0.587, 0.114));

    // glow from the bright parts
    vec3 glow = vec3(0.0);
    for (int i = -2; i <= 2; i++)
    {
        for (int j = -2; j <= 2; j++)
        {
            vec3 s = Texel(tex, uv + vec2(float(i), float(j)) * px * 2.5).rgb;
            glow += max(s - 0.55, 0.0);
        }
    }
    glow = glow / 25.0 * 3.0;

    // warm grade, rosy shadows
    col = mix(vec3(lum), col, 1.1);
    col *= vec3(1.10, 0.97, 0.78);
    col += (1.0 - lum) * vec3(0.05, 0.01, 0.03);

    // sun haze from the top right
    vec2 d = (uv - vec2(0.88, 0.08)) * vec2(aspect, 1.0);
    float haze = pow(clamp(1.0 - length(d) * 0.85, 0.0, 1.0), 2.0);
    col += haze * vec3(1.0, 0.65, 0.25) * 0.22 * (0.93 + 0.07 * sin(t * 0.5));

    col += glow * vec3(1.0, 0.75, 0.4);

    // gentle vignette
    vec2 c = uv - 0.5;
    col *= 1.0 - 0.35 * dot(c, c) * 2.0;

    return vec4(clamp(col, 0.0, 1.0), 1.0);
}