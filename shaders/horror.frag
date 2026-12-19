/*
    Horror
    Drained, sickly colour and crushed blacks. Darkness crawls in from the
    edges of the screen, with dark red veins creeping out ahead of it, all of
    it pulsing with a heartbeat. Every few seconds a pair of pale eyes opens in
    the dark at the side of the screen, watches, blinks, and is gone. The
    picture breathes, the edges fringe with colour, and now and then the light
    dips for a moment. No fast strobing.
*/

extern vec2 inputSize;
extern vec2 outputSize;
extern float time;

float hash(vec2 p)
{
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

float vnoise(vec2 p)
{
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = hash(i);
    float b = hash(i + vec2(1.0, 0.0));
    float c = hash(i + vec2(0.0, 1.0));
    float d = hash(i + vec2(1.0, 1.0));
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p)
{
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 4; i++)
    {
        v += a * vnoise(p);
        p *= 2.03;
        a *= 0.5;
    }
    return v;
}

// a double thump every 1.4 seconds
float heartbeat(float t)
{
    float p = fract(t / 1.4);
    float x1 = (p - 0.08) * 14.0;
    float x2 = (p - 0.30) * 12.0;
    return exp(-x1 * x1) + exp(-x2 * x2) * 0.7;
}

vec4 effect(vec4 vcolor, Image tex, vec2 uv, vec2 pixel_coords)
{
    float t = mod(time, 1000.0);
    float aspect = inputSize.x / inputSize.y;
    float beat = heartbeat(t);

    vec2 c = uv - 0.5;
    vec2 q = c * vec2(aspect, 1.0);
    float rd = length(c) * 1.414;

    // the picture breathes, and jolts a little with each beat
    float zoom = 1.0 - 0.012 * beat - 0.01 * sin(t * 0.5);
    vec2 p = c * zoom + 0.5;

    // colour fringing that grows towards the edges and with the heartbeat
    float ca = rd * rd * 0.006 * (1.0 + beat);
    vec3 col;
    col.r = Texel(tex, clamp(p + c * ca, 0.0, 1.0)).r;
    col.g = Texel(tex, clamp(p, 0.0, 1.0)).g;
    col.b = Texel(tex, clamp(p - c * ca, 0.0, 1.0)).b;

    // drained, sickly, crushed
    float lum = dot(col, vec3(0.299, 0.587, 0.114));
    col = mix(vec3(lum), col, 0.35);
    col *= vec3(0.85, 1.0, 0.88);
    col = pow(col, vec3(1.35)) * 0.85;

    // darkness creeping in from the edges, in and out over about a minute
    float creep = 0.5 + 0.5 * sin(t * 0.11);
    float reach = 0.14 + 0.22 * creep + 0.05 * beat;
    float distEdge = min(min(uv.x, 1.0 - uv.x) * aspect, min(uv.y, 1.0 - uv.y));
    float n = fbm(q * 3.0 + vec2(0.0, t * 0.08));
    float n2 = fbm(q * 6.0 - vec2(t * 0.05, 0.0));
    float mass = 1.0 - smoothstep(reach * 0.2, reach, distEdge + (n - 0.5) * 0.22);

    // dark red veins reaching out ahead of it
    float ridge = 1.0 - abs(n2 - 0.5) * 2.0;
    float vein = smoothstep(0.90, 0.98, ridge) * (1.0 - smoothstep(reach, reach * 2.2, distEdge));

    col = mix(col, vec3(0.0), mass * 0.92);
    col = mix(col, vec3(0.32, 0.0, 0.02) * (0.6 + 0.8 * beat), vein * 0.85 * (1.0 - mass));

    // a red throb at the edges with every beat
    col += vec3(0.18, 0.0, 0.0) * beat * smoothstep(0.4, 1.0, rd);

    // something watching from the dark: pale eyes, a few seconds each, one blink
    float epoch = floor(t / 7.0);
    float lt = t - epoch * 7.0;
    float seen = smoothstep(0.8, 1.6, lt) * (1.0 - smoothstep(4.2, 5.0, lt));
    float blink = 1.0 - step(2.9, lt) * step(lt, 3.1);
    float side = step(0.5, hash(vec2(epoch, 1.0)));
    vec2 ec = vec2(mix(0.045, 0.955, side), 0.25 + 0.5 * hash(vec2(epoch, 2.0)));
    vec2 ed = (uv - ec) * vec2(aspect, 1.0);
    float eyeL = length((ed + vec2(0.035, 0.0)) * vec2(1.0, 2.6));
    float eyeR = length((ed - vec2(0.035, 0.0)) * vec2(1.0, 2.6));
    float eyes = (1.0 - smoothstep(0.012, 0.02, eyeL)) + (1.0 - smoothstep(0.012, 0.02, eyeR));
    float halo = (exp(-eyeL * 45.0) + exp(-eyeR * 45.0)) * 0.15;
    col += vec3(0.9, 0.95, 0.8) * (eyes * 0.85 + halo) * seen * blink * mass;

    // rarely, the light dips for a moment
    float dip = step(0.965, hash(vec2(floor(t * 6.0), 3.0)));
    col *= 1.0 - 0.45 * dip;

    // film grain and a heavy vignette
    col += (hash(uv * outputSize + floor(t * 20.0)) - 0.5) * 0.09;
    col *= 1.0 - 0.6 * rd * rd;

    return vec4(clamp(col, 0.0, 1.0), 1.0);
}