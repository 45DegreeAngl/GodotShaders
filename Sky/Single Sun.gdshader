shader_type sky;

group_uniforms sun;
uniform float sun_softness = 0.01;

void sky() {
	if (LIGHT0_ENABLED){
		vec3 sphere_ang = acos(EYEDIR)/PI;
		float sun_angle = acos(dot(EYEDIR,LIGHT0_DIRECTION));
		float sun_disc = smoothstep(LIGHT0_SIZE,LIGHT0_SIZE-sun_softness,sun_angle);
		float sun_energy = LIGHT0_ENERGY;
		vec3 sun = LIGHT0_COLOR * sun_energy;
		
		COLOR = mix(COLOR,sun,sun_disc);
	}
	
}
