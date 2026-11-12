shader_type canvas_item;
render_mode unshaded;
// v72: police officers looked washed out next to other NPCs. Restore colour
// depth: a bit more saturation and contrast, slightly deeper mid-tones.
uniform float saturation = 1.32;
uniform float contrast = 1.16;
uniform float gain = 0.94;
void fragment() {
    vec4 c = COLOR;
    float l = dot(c.rgb, vec3(0.299, 0.587, 0.114));
    vec3 s = mix(vec3(l), c.rgb, saturation);
    s = (s - 0.5) * contrast + 0.5;
    c.rgb = clamp(s * gain, 0.0, 1.0);
    COLOR = c;
}
