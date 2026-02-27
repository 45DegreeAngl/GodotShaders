extends Node3D

var dir_lights:Array[DirectionalLight3D]
var sky_mat:ShaderMaterial
var tex:Texture2D

func _ready() -> void:
	for child in $Lights.get_children():
		if child is DirectionalLight3D:
			dir_lights.append(child)
	for child in get_children():
		if child is WorldEnvironment and child.environment:
			var env:Environment = child.environment
			if env.sky:
				var sky:Sky = env.sky
				if sky.sky_material:
					sky_mat = sky.sky_material
					if sky_mat.get_shader_parameter("suns_tex"):
						tex = sky_mat.get_shader_parameter("suns_tex")
	update_texture()


var rot_append:Vector3
@export var rot_speed:float = 10.0

func _process(delta: float) -> void:
	var rot_x = randf_range(-1,1)
	var rot_y = randf_range(-1,1)
	var rot_z = randf_range(-1,1)
	rot_append = Vector3(rot_x,rot_y,rot_z)*rot_speed
	
	$Lights.rotation += rot_append*delta
	update_texture()

func update_texture():
	var count = dir_lights.size()
	# Width is 4 columns (data points), Height is number of lights
	var img: Image = Image.create_empty(4, count, false, Image.FORMAT_RGBAF)
	
	for i in range(count):
		var cur_light: DirectionalLight3D = dir_lights[i]
		
		# 1. Enabled, Energy, Size (using RGBA)
		var angle_rad = deg_to_rad(cur_light.light_angular_distance)
		var ena_ene_siz = Color(1.0 if cur_light.visible else 0.0, cur_light.light_energy, angle_rad, 1.0)
		img.set_pixel(0, i, ena_ene_siz)
		
		# 2. Color
		img.set_pixel(1, i, Color(cur_light.light_color.r, cur_light.light_color.g, cur_light.light_color.b))
		
		# 3. Direction (using global_transform basis)
		var dir: Vector3 = -cur_light.global_transform.basis.z.normalized()
		img.set_pixel(2, i, Color(dir.x, dir.y, dir.z))
		
		# 4. Padding/Misc (unused)
		img.set_pixel(3, i, Color(0,0,0,0))
	
	var texire = ImageTexture.create_from_image(img)
	$CanvasLayer/Noise.texture = texire
	sky_mat.set_shader_parameter("suns_tex", texire)


func _on_timer_timeout() -> void:
	pass
	##var rot_x = randf_range(-180,180)
	##var rot_y = randf_range(-180,180)
	##var rot_z = randf_range(-180,180)
	##rot_append = Vector3(rot_x,rot_y,rot_z)
	##$Lights.rotation += rot_append
	#update_texture()
