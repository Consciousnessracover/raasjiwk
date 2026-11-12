shader_type canvas_item;

// Small, slow distortion retains the painted reflections while making them move.
void fragment() {
    vec2 uv = UV;
    float t = TIME;
    uv.x += sin(uv.y * 43.0 + t * 0.8) * 0.0035;
    uv.y += sin(uv.x * 24.0 + t * 0.55) * 0.002;
    vec4 water = texture(TEXTURE, clamp(uv, vec2(0.001), vec2(0.999)));
    float ripple = sin(uv.y * 155.0 - t * 1.25 + sin(uv.x * 29.0 + t * 0.28) * 2.0);
    float streak = smoothstep(0.965, 0.995, ripple) * smoothstep(0.35, 0.8, sin(uv.x * 28.0 + uv.y * 19.0 + t * 0.2));
    water.rgb = mix(water.rgb, vec3(0.57, 0.84, 0.88), streak * 0.20);
    COLOR = water;
}
