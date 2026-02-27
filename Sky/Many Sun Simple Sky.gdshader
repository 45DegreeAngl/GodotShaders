shader_type sky;

//As many light bodies the sky shader, simple simple shader

group_uniforms sky;
uniform vec4 sky_color:source_color = vec4(0.0,0.0,1.0,0.8);

group_uniforms lights;
uniform float light_sizes[4];
uniform float light_softness[4];

void sky() {
	//default sky color
	COLOR = sky_color.rgb;
	ALPHA = sky_color.a;
	
	bool lights[4] = bool[4](LIGHT0_ENABLED,LIGHT1_ENABLED,LIGHT2_ENABLED,LIGHT3_ENABLED);
	
	vec3 sphere_ang = acos(EYEDIR)/PI;
	
	//loop through each light this is a one and done.
	for (int i = 4;i>=0;--i){
		if (!lights[i]){
			continue;
		}
		vec3 l_col = vec3(-1.0);
		vec3 l_dir;
		float l_eng = -1.0;
		
		switch (i){
			case 0:
				l_col = LIGHT0_COLOR;
				l_dir = LIGHT0_DIRECTION;
				l_eng = LIGHT0_ENERGY;
				break;
			case 1:
				l_col = LIGHT1_COLOR;
				l_dir = LIGHT1_DIRECTION;
				l_eng = LIGHT1_ENERGY;
				break;
			case 2:
				l_col = LIGHT2_COLOR;
				l_dir = LIGHT2_DIRECTION;
				l_eng = LIGHT2_ENERGY;
				break;
			case 3:
				l_col = LIGHT3_COLOR;
				l_dir = LIGHT3_DIRECTION;
				l_eng = LIGHT3_ENERGY;
				break;
		}
		if(sign(l_eng)==0.0){
				continue;
		}
		
		float light_angle = acos(dot(EYEDIR,l_dir));
		float l_size = light_sizes[i];
		float l_softness = light_softness[i];
		float light_disc = smoothstep(l_size,l_size-l_softness,light_angle);
		
		vec3 light = l_col * l_eng;
		
		COLOR = mix(COLOR,light,light_disc);
		
	}
}
