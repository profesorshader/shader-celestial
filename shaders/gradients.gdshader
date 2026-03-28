shader_type sky;

uniform vec3 sky_color_a : source_color = vec3(0.5, 0.8, 1.0);
uniform vec3 sky_color_b : source_color = vec3(0.3, 0.5, 1.0);

uniform vec3 ground_color_a : source_color = vec3(1.0, 0.8, 0.5);
uniform vec3 ground_color_b : source_color = vec3(1.0, 0.5, 0.3);

vec3 do_ceil(vec3 eye) {
	return mix(sky_color_a, sky_color_b, eye.y);
}

vec3 do_floor(vec3 eye) {
	return mix(ground_color_a, ground_color_b, -eye.y);
}

void sky() {
	COLOR = vec3(0.0);
	COLOR += EYEDIR.y > 0.0 ? do_ceil(EYEDIR) : vec3(0.0);
	COLOR += EYEDIR.y < 0.0 ? do_floor(EYEDIR) : vec3(0.0);
}
