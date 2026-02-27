shader_type sky;

group_uniforms sky;
uniform vec4 sky_color:source_color = vec4(0.0,0.0,1.0,1.0);

group_uniforms sun;
uniform float sun_size = 0.015;
uniform float sun_softness = 0.01;

void sky() {
	COLOR = sky_color.rgb;
	ALPHA = sky_color.a;
	
	if (LIGHT0_ENABLED){
		vec3 sphere_ang = acos(EYEDIR)/PI;
		float sun_angle = acos(dot(EYEDIR,LIGHT0_DIRECTION));
		float sun_disc = smoothstep(sun_size,sun_size-sun_softness,sun_angle);
		float sun_energy = LIGHT0_ENERGY;
		vec3 sun = LIGHT0_COLOR * sun_energy;
		
		COLOR = mix(COLOR,sun,sun_disc);
	}
	
}
