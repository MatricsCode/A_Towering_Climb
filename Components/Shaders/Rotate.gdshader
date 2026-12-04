shader_type canvas_item;

void vertex() {
	VERTEX.x = VERTEX.x + VERTEX.x * sin(TIME);
	VERTEX.y = VERTEX.y + VERTEX.y * cos(TIME);
}
