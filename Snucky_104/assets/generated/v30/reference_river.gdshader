shader_type canvas_item;
varying vec2 world_pixel;
void vertex() { world_pixel = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy; }
void fragment() {
    vec2 uv = world_pixel / 256.0;
    uv.x += sin(world_pixel.y * 0.018 + TIME * 0.6) * 0.009;
    uv.y += sin(world_pixel.x * 0.021 + TIME * 0.4) * 0.006;
    vec4 water = texture(TEXTURE, fract(uv));
    water.rgb = mix(water.rgb, vec3(0.045,0.21,0.28), 0.35);
    float ripple = smoothstep(0.97, 1.0, sin(world_pixel.y * 0.12 - TIME + sin(world_pixel.x * 0.04)));
    water.rgb += vec3(0.13,0.22,0.23) * ripple * 0.18;
    COLOR = water;
}
