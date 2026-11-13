shader_type canvas_item;
uniform bool window_tint56 = false;
uniform bool paint_enabled = false;
uniform vec4 body_paint : source_color = vec4(1.0);
uniform float damage_level : hint_range(0.0,1.0) = 0.0;
uniform vec2 glass_center = vec2(0.5,0.38);
uniform vec2 glass_size = vec2(0.25,0.12);
uniform vec2 dent_center = vec2(0.5,0.15);
void fragment() {
    vec4 pixel=COLOR;
    if (paint_enabled) {
        float maximum=max(pixel.r,max(pixel.g,pixel.b));
        float minimum=min(pixel.r,min(pixel.g,pixel.b));
        float neutral=1.0-smoothstep(0.15,0.32,maximum-minimum);
        float metal=smoothstep(0.18,0.36,maximum)*(1.0-smoothstep(0.92,1.0,maximum))*neutral;
        pixel.rgb=mix(pixel.rgb,body_paint.rgb*(0.55+maximum*0.65),metal*0.92);
    }

    if (damage_level > 0.001) {
    vec2 p=(UV-glass_center)/glass_size;
    float window=1.0-smoothstep(0.72,1.0,length(p));
    float spokes=min(abs(p.x*0.83+p.y*0.56),min(abs(p.x*0.35-p.y*0.94),abs(p.y+0.17*sin(p.x*9.0))));
    float crack=(1.0-smoothstep(0.012,0.030,spokes))*window;
    float rim=(1.0-smoothstep(0.012,0.028,abs(length(p-vec2(0.10,-0.05))-0.36)))*window;
    float dent=1.0-smoothstep(0.0,0.18,length((UV-dent_center)*vec2(1.0,0.7)));
    pixel.rgb=mix(pixel.rgb,pixel.rgb*0.48,damage_level*dent*0.65);
    pixel.rgb=mix(pixel.rgb,vec3(0.78,0.90,0.93),clamp((crack+rim*0.65)*damage_level*0.85,0.0,0.85));
    }
    if (window_tint56) {
        float tint_mask56=1.0-smoothstep(0.68,1.0,length((UV-glass_center)/glass_size));
        pixel.rgb=mix(pixel.rgb,vec3(0.018,0.028,0.037),tint_mask56*0.92);
    }
    COLOR=pixel;
}
