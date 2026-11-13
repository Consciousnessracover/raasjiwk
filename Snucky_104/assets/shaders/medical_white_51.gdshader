shader_type canvas_item;
render_mode unshaded,blend_add;
void fragment(){vec4 c=texture(TEXTURE,UV);float l=max(c.r,max(c.g,c.b));COLOR=vec4(vec3(l),c.a);}
