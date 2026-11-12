shader_type canvas_item;
render_mode unshaded;
// v73.2: thieves wear black. Everything except skin becomes dark charcoal;
// with a balaclava the head's skin is covered too (eyes keep a pale glint).
uniform bool balaclava = false;
uniform vec2 frames = vec2(9.0, 4.0);
void fragment() {
    vec4 c = texture(TEXTURE, UV);
    vec2 cell = fract(UV * frames);
    float mx = max(c.r, max(c.g, c.b));
    float mn = min(c.r, min(c.g, c.b));
    float sat = (mx - mn) / max(mx, 0.001);
    bool skin = c.r > c.g && c.g > c.b && (c.r - c.b) > 0.12 && c.r > 0.3 && sat > 0.15 && sat < 0.74 && cell.y < 0.7;
    float lum = dot(c.rgb, vec3(0.3, 0.59, 0.11));
    vec3 black = vec3(0.035) + vec3(lum * 0.22);
    bool head = cell.y < 0.47;
    if (!skin || (balaclava && head && lum < 0.82)) {
        c.rgb = black;
    }
    COLOR = c * COLOR;
}
