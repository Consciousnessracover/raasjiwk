shader_type canvas_item;
void fragment(){vec4 c=texture(TEXTURE,UV);if(c.b>c.r*1.2 && c.b>c.g*1.1)c.rgb=vec3(max(c.b,.7));COLOR=c;}
