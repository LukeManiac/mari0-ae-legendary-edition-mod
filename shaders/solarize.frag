/*
    Solarize
    Everything brighter than a threshold flips to its negative, per colour
    channel. The three thresholds drift slowly out of step, so the colours
    keep shifting through odd, psychedelic tones.
*/

extern float time;

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    float t = mod(time, 1000.0);
    vec3 col = Texel(tex, uv).rgb;

    vec3 thr = vec3(0.50 + 0.12 * sin(t * 0.45),
                    0.50 + 0.12 * sin(t * 0.37 + 2.0),
                    0.50 + 0.12 * sin(t * 0.31 + 4.0));

    vec3 flipped = smoothstep(thr - 0.04, thr + 0.04, col);
    col = mix(col, 1.0 - col, flipped);

    // more punch
    float lum = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(vec3(lum), col, 1.35);
    col = (col - 0.5) * 1.12 + 0.5;

    return vec4(clamp(col, 0.0, 1.0), 1.0);
}