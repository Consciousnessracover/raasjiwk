shader_type canvas_item;
render_mode unshaded;

uniform vec2 rect_size = vec2(100.0, 100.0);
uniform float radius = 16.0;
uniform vec4 tint : source_color = vec4(0.05, 0.22, 0.30, 0.62);
uniform vec4 water_color : source_color = vec4(0.10, 0.62, 0.78, 0.55);
uniform vec4 rim_color : source_color = vec4(0.75, 0.97, 1.0, 0.95);
uniform float water_level = 0.62;
uniform float wave_strength = 0.2;
uniform float time_offset = 0.0;
uniform bool use_screen = false;
uniform sampler2D screen_tex : hint_screen_texture, filter_linear;

float sd_round_box(vec2 p, vec2 b, float r) {
    vec2 q = abs(p) - b + vec2(r);
    return length(max(q, vec2(0.0))) + min(max(q.x, q.y), 0.0) - r;
}

void fragment() {
    vec2 p = UV * rect_size;
    vec2 c = p - rect_size * 0.5;
    float r = min(radius, min(rect_size.x, rect_size.y) * 0.5);
    float d = sd_round_box(c, rect_size * 0.5 - vec2(1.5), r);
    float inside = 1.0 - smoothstep(-0.8, 0.8, d);
    float wave = sin(p.x * 0.025 + TIME * 1.15 + time_offset);
    vec2 n = c / max(rect_size * 0.5, vec2(1.0));
    float edge = smoothstep(-16.0, 0.0, d);
    vec3 base = tint.rgb;
    if (use_screen) {
        vec2 refracted_uv = SCREEN_UV - (n * edge * 5.0 + vec2(wave, -wave) * wave_strength * 2.0) * SCREEN_PIXEL_SIZE;
        base = mix(texture(screen_tex, refracted_uv).rgb, tint.rgb, tint.a);
    }
    float level = rect_size.y * (water_level + 0.012 * wave * wave_strength);
    float liquid = smoothstep(level - 2.0, level + 2.0, p.y);
    vec3 col = mix(base, mix(base, water_color.rgb, 0.65), liquid * water_color.a);
    float gloss = (1.0 - smoothstep(0.0, rect_size.y * 0.42, p.y)) * 0.16;
    gloss += (1.0 - smoothstep(0.0, 3.0, abs(p.y - rect_size.y * 0.16 - c.x * 0.08))) * 0.05;
    col += vec3(gloss);
    col *= 1.0 - 0.22 * smoothstep(-12.0, 0.0, d) * smoothstep(0.35, 1.0, UV.y);
    float rim = 1.0 - smoothstep(0.0, 2.0, abs(d + 1.4));
    float lit = clamp(0.5 - n.y * 0.6 - n.x * 0.2, 0.0, 1.0);
    col = mix(col, rim_color.rgb, rim * rim_color.a * (0.35 + 0.65 * lit));
    COLOR = vec4(col, inside * (use_screen ? 1.0 : 0.88));
}
