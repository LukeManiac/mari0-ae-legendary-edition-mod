/*
    Dream warp
    A slow wobble that breathes in and out, a faint ghost of the picture a
    moment ago, soft bloom and a lilac pastel wash. A flashback, basically.
*/

extern vec2 inputSize;
extern float time;

vec2 warp(vec2 uv, float t, float k)
{
    vec2 w;
    w.x = sin(uv.y * 9.0 + t * 0.9) * 0.006 + sin(uv.y * 23.0 - t * 0.6) * 0.002;
    w.y = sin(uv.x * 7.0 + t * 0.7) * 0.006 + sin(uv.x * 17.0 + t * 0.5) * 0.002;
    return clamp(uv + w * k, 0.0, 1.0);
}

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    float t = mod(time, 1000.0);
    vec2 px = 1.0 / inputSize;
    float k = 0.8 + 0.4 * sin(t * 0.3);

    vec3 a = Texel(tex, warp(uv, t, k)).rgb;
    vec3 ghost = Texel(tex, warp(uv, t - 1.2, k * 1.8)).rgb;
    vec3 col = mix(a, ghost, 0.35);

    // soft bloom
    vec3 soft = vec3(0.0);
    for (int i = -1; i <= 1; i++)
    {
        for (int j = -1; j <= 1; j++)
        {
            soft += Texel(tex, warp(uv, t, k) + vec2(float(i), float(j)) * px * 3.0).rgb;
        }
    }
    soft /= 9.0;
    col = mix(col, soft, 0.35) + max(soft - 0.6, 0.0) * 0.6;

    // pastel, lilac lift
    float lum = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(vec3(lum), col, 0.85) + vec3(0.04, 0.02, 0.06);

    vec2 c = uv - 0.5;
    col *= 1.0 - 0.4 * dot(c, c);

    return vec4(clamp(col, 0.0, 1.0), 1.0);
}