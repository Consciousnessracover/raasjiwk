shader_type canvas_item;
uniform float night_strength : hint_range(0.0,1.0)=0.0;
varying vec4 vertex_tint;
void vertex(){vertex_tint=COLOR;}
void fragment(){
    vec4 art=texture(TEXTURE,UV);
    // Tint only blue glass pixels in the facade. Never paint rectangles over
    // the image: window frames, doors, roof and transparent margins stay intact.
    float glass=step(art.r*1.09,art.b)*step(art.r*1.04,art.g);
    glass*=1.0-step(0.49,art.r);
    glass*=smoothstep(0.28,0.36,UV.y);
    vec3 warm=vec3(0.82,0.66,0.36);
    art.rgb=mix(art.rgb,warm,glass*night_strength*0.68);
    COLOR=art*vertex_tint;
}
