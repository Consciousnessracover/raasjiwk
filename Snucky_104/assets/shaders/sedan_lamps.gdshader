shader_type canvas_item;
uniform bool window_tint56 = false;
uniform bool paint_enabled = false;
uniform vec4 body_paint : source_color = vec4(1.0);
uniform bool headlights_on = true;
uniform bool braking = false;
uniform float damage_level : hint_range(0.0,1.0) = 0.0;
void fragment() {
    vec4 pixel = COLOR;
    if (paint_enabled) {
        float maximum=max(pixel.r,max(pixel.g,pixel.b));
        float minimum=min(pixel.r,min(pixel.g,pixel.b));
        float neutral=1.0-smoothstep(0.15,0.32,maximum-minimum);
        float metal=smoothstep(0.18,0.36,maximum)*(1.0-smoothstep(0.92,1.0,maximum))*neutral;
        pixel.rgb=mix(pixel.rgb,body_paint.rgb*(0.55+maximum*0.65),metal*0.92);
    }

    // UVs refer to the original atlas, not the cropped vehicle rectangle.
    float top = 1.0 - smoothstep(0.65, 1.0, length((UV-vec2(0.950,0.265))/vec2(0.060,0.110)));
    float bottom = 1.0 - smoothstep(0.65, 1.0, length((UV-vec2(0.943,0.608))/vec2(0.065,0.105)));
    if (!headlights_on) {
        pixel.rgb = mix(pixel.rgb, pixel.rgb*vec3(0.20,0.23,0.28), max(top,bottom)*0.88);
    }
    if (braking) {
        float rear_a = 1.0 - smoothstep(0.1, 1.0, length((UV-vec2(0.107,0.175))/vec2(0.022,0.085)));
        float rear_b = 1.0 - smoothstep(0.1, 1.0, length((UV-vec2(0.108,0.490))/vec2(0.036,0.110)));
        pixel.rgb += vec3(0.65,0.045,0.015) * max(rear_a,rear_b) * pixel.a;
    }
    if (damage_level > 0.001) {
    vec2 p=(UV-vec2(0.70,0.38))/vec2(0.12,0.22);
    float window=1.0-smoothstep(0.72,1.0,length(p));
    float line=min(abs(p.x*0.83+p.y*0.56),min(abs(p.x*0.35-p.y*0.94),abs(p.y+0.12*sin(p.x*9.0))));
    float crack=(1.0-smoothstep(0.012,0.030,line))*window;
    float dent=1.0-smoothstep(0.0,0.12,length(UV-vec2(0.94,0.42)));
    pixel.rgb=mix(pixel.rgb,pixel.rgb*0.5,damage_level*dent*0.6);
    pixel.rgb=mix(pixel.rgb,vec3(0.78,0.90,0.93),crack*damage_level*0.85);
    }
    if (window_tint56) {
        float tint_mask56=1.0-smoothstep(0.68,1.0,length((UV-vec2(0.70,0.38))/vec2(0.12,0.22)));
        pixel.rgb=mix(pixel.rgb,vec3(0.018,0.028,0.037),tint_mask56*0.92);
    }
    COLOR = pixel;
}
