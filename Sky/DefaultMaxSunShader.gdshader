shader_type sky;

group_uniforms lights;
uniform float light_softness[4];

//struct is sorted by simplicity of data type, then alphabetically.
struct dir_light{
	bool enabled;//this is whether or not the light is visible and in the scene
	float energy;//this is the energy float on the directional light
	float size;//this is angular distance float on the directional light
	vec3 color;//this is the color vec3 on the directional light
	vec3 direction;//this is the rotation of the directional light
};
//By default, godot shaders only really allow 4 suns, directional lights from top of the scene tree to bottom.
//if you want custom suns past this, you will need to have to create a uniform array for each sun, then dynamically use this.
//I suggest since the only real dynamic data type is sampler to use sets of pixels color values to match to the dir_light
//it would go something like this:
//uniform sampler2D suns_tex;
//void sky(){
	//ivec2 size = textureSize(suns_tex,0);
//
////separate suns by their row, so each new sun is a new row
	//for(int row = 0;row<size.y;row++){
		//dir_light new_light;
		//vec4 ena_ene_siz_sof = texture(suns_tex,vec2(0.0,float(row)));
		//new_light.enabled = step(0.5,ena_ene_siz_sof.r)==1.0;
		//new_light.energy = ena_ene_siz_sof.g;
		////we multiply by radians(90.0) because LIGHTX_SIZE is expressed as radians from 0 to 90 degrees
		//new_light.size = ena_ene_siz_sof.b * radians(90.0);
		//float l_softness = ena_ene_siz_sof.a;
		//new_light.color = texture(suns_tex,vec2(0.0,float(row))).xyz;
		//new_light.direction = texture(suns_tex,vec2(0.0,float(row))).xyz;
		//new_light.direction.x = texture(suns_tex,vec2(0.0,
		//new_light.direciton.y
		//new_light.direction.z
		////if the light has no energy, no point in showing it
		//if(sign(new_light.energy)==0.0){
			//continue;
		//}
//
		//float light_angle = acos(dot(EYEDIR,new_light.direction));
		//float light_disc = smoothstep(new_light.size,new_light.size-l_softness,light_angle);
//
		//vec3 light = new_light.color * new_light.color;
//
		//COLOR = mix(COLOR,light,light_disc);
	//}
//}

void sky() {
	
	bool lights[4] = bool[4](LIGHT0_ENABLED,LIGHT1_ENABLED,LIGHT2_ENABLED,LIGHT3_ENABLED);
	
	
	vec3 sphere_ang = acos(EYEDIR)/PI;
	//loop through each light this is a one and done.
	for (int i = 4;i>=0;--i){
		dir_light new_light;
		new_light.enabled = lights[i];//completely unecessary line, but there for redundancy
		if (!lights[i]){
			continue;
		}
		
		switch (i){
			case 0:
				new_light.energy = LIGHT0_ENERGY;//this is the energy float on the directional light
				new_light.size = LIGHT0_SIZE;//this is angular distance float on the directional light
				new_light.color = LIGHT0_COLOR;//this is the color vec3 on the directional light
				new_light.direction = LIGHT0_DIRECTION;//this is the rotation of the directional light
				break;
			case 1:
				new_light.energy = LIGHT1_ENERGY;
				new_light.size = LIGHT1_SIZE;
				new_light.color = LIGHT1_COLOR;
				new_light.direction = LIGHT1_DIRECTION;
				break;
			case 2:
				new_light.energy = LIGHT2_ENERGY;
				new_light.size = LIGHT2_SIZE;
				new_light.color = LIGHT2_COLOR;
				new_light.direction = LIGHT2_DIRECTION;
				break;
			case 3:
				new_light.energy = LIGHT3_ENERGY;
				new_light.size = LIGHT3_SIZE;
				new_light.color = LIGHT3_COLOR;
				new_light.direction = LIGHT3_DIRECTION;
				break;
		}
		//if the light has no energy, no point in showing it
		if(sign(new_light.energy)==0.0){
				continue;
		}
		
		
		float light_angle = acos(dot(EYEDIR,new_light.direction));
		float l_softness = light_softness[i];
		float light_disc = smoothstep(new_light.size,new_light.size-l_softness,light_angle);
		
		vec3 light = new_light.color * new_light.energy;
		
		COLOR = mix(COLOR,light,light_disc);
		
	}
}
