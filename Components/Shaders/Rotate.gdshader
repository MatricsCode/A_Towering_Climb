shader_type canvas_item;

void vertex() {
	VERTEX.x = VERTEX.x + VERTEX.y * sin(TIME);
	VERTEX.y = VERTEX.y + VERTEX.x * cos(TIME);
}

void fragment() {
	// Called for every pixel the material is visible on.
}
