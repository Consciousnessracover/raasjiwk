shader_type canvas_item;
render_mode unshaded;
void fragment(){
    vec4 art=texture(TEXTURE,UV);
    float bright=max(art.r,max(art.g,art.b));
    float pane=smoothstep(0.18,0.38,bright);
    art.a*=mix(1.0,0.22,pane);
    COLOR=art;
}
