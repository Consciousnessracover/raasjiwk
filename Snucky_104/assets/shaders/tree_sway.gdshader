shader_type canvas_item;

void vertex() {
	float sway = sin(TIME * 1.15 + UV.x * 4.0) * (1.4 * (1.0 - UV.y));
	VERTEX.x += sway;
}
