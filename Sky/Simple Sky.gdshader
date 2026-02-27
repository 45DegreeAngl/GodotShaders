shader_type sky;

group_uniforms sky;
uniform vec4 sky_color:source_color = vec4(0.0,0.0,1.0,1.0);

void sky() {
	COLOR = sky_color.rgb;
	ALPHA = sky_color.a;
}
