shader_type canvas_item;

void vertex() {
	COLOR.a = VERTEX.y * 0.25 + 1.0;
}

void fragment() {
	//pass
}
