shader_type sky;

uniform vec3 sky_color : source_color = vec3(0.3, 0.5, 1.0);

void sky() {
	COLOR = sky_color;
}
