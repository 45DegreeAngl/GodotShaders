shader_type spatial;
render_mode cull_back;

group_uniforms VertexBuiltIns;
uniform int vertex_const_frag_rep:hint_enum("VERTEX","VERTEX_ID","NORMAL","UV","COLOR") = 0;
varying vec3 v;
varying flat int v_id;
varying vec3 n;
varying vec2 uv;
varying vec4 c;

struct balls{
	int balls2;
};

// Called for every vertex the material is visible on.
void vertex() {
	//The location of the vertex
	v = VERTEX;//VERTEX is a vec3 variable
	//The id of the vertex
	v_id = VERTEX_ID;//VERTEX_ID is an int variable
	//The normal to the vertex
	n = NORMAL;//NORMAL is a vec3 variable
	//
	uv = UV;
	c = COLOR;
}
// Called for every pixel the material is visible on.
void fragment() {
	ALPHA = 1.0;
	switch(vertex_const_frag_rep){
		case 0:
			ALBEDO = v;
			break;
		case 1:
			ALBEDO = vec3(float(v_id%2));
			break;
		case 2:
			ALBEDO = n;
			break;
		case 3:
			ALBEDO = vec3(uv.x,uv.y,length(uv));
			break;
		case 4:
			ALBEDO = c.rgb;
			ALPHA = c.a;
			break;
	}
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
