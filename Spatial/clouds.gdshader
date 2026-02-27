shader_type fog;
// The 3D Noise Texture (set this in the Inspector)
uniform sampler3D noise_tex;

// Controls
uniform float density : hint_range(0.0, 10.0) = 1.0;
uniform vec4 cloud_color : source_color = vec4(1.0);
uniform float scale : hint_range(0.01, 2.0) = 0.1;
uniform vec3 scroll_direction = vec3(1.0, 0.0, 0.0);
uniform float speed : hint_range(0.0, 5.0) = 0.2;

void fog() {
	// Calculate scrolling UVs based on world position
	vec3 uvw = WORLD_POSITION * scale;
	uvw += scroll_direction * TIME * speed;

	// Sample the 3D texture
	float noise_val = texture(noise_tex, uvw).r;

	// Shape the noise into "clouds" using smoothstep
	// This clips the gray areas and leaves only the "puffy" parts
	float mask = smoothstep(0.4, 0.8, noise_val);

	DENSITY = mask * density;
	ALBEDO = cloud_color.rgb;

	// Optional: Fade out at the edges of the FogVolume to prevent "clipping"
	DENSITY *= UVW.x * (1.0 - UVW.x) * UVW.y * (1.0 - UVW.y) * UVW.z * (1.0 - UVW.z) * 64.0;
}