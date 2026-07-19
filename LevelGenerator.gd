extends Node3D

@export var boulder_container: Node3D

var easy = []
var medium = []
var hard = []

const MAX_BOULDERS_PER_TOWER = 33
const MAX_HEIGHT = 1000.0

func _ready():
	load_boulders()
	print("Easy:", easy.size())
	print("Medium:", medium.size())
	print("Hard:", hard.size())
	generate_test_tower()



func load_boulders():
	for i in range(28):
		easy.append(load("res://Meshes/Boulders/Easy/Easy_%d.glb" % i))
		medium.append(load("res://Meshes/Boulders/Medium/Medium_%d.glb" % i))
		hard.append(load("res://Meshes/Boulders/Hard/Hard_%d.glb" % i))

func generate_test_tower():
	var tower_position = Vector3.ZERO
	
	var tower_lean = Vector3(
		randf_range(-0.05,0.05),
		0,
		randf_range(-0.05,0.05)
	)

	for level in range(MAX_BOULDERS_PER_TOWER):
		if tower_position.y > MAX_HEIGHT:
			break

		var scene = choose_boulder(level + 1)
		var boulder = scene.instantiate()

		boulder_container.add_child(boulder)
		boulder.position = tower_position

		print(
	boulder.name,
	" position: ",
	boulder.position
)

		boulder.rotation_degrees = Vector3(
			randf_range(-5,5),
			randf_range(-10,10),
			randf_range(-5,5)
		)

		await get_tree().process_frame

		var height = get_boulder_height(boulder)

		tower_position.y += height * 0.8
		tower_position.x += tower_lean.x
		tower_position.z += tower_lean.z

func get_boulder_height(boulder):
	var mesh_instance = find_mesh(boulder)

	if mesh_instance == null:
		print("NO BOULDER MESH FOUND")
		return 25.0

	var aabb = mesh_instance.get_aabb()
	var mesh_scale = mesh_instance.global_transform.basis.get_scale()

	return aabb.size.y * mesh_scale.y

func find_mesh(node):
	for child in node.get_children():
		if child is MeshInstance3D and "Boulder" in child.name:
			return child

		var result = find_mesh(child)
		if result != null:
			return result

	return null

func choose_boulder(level):
	if level <= 2:
		return easy.pick_random()

	var roll = randf()

	if level <= 8:
		if roll < 0.8:
			return easy.pick_random()
		elif roll < 0.9:
			return medium.pick_random()
		else:
			return hard.pick_random()

	elif level <= 14:
		if roll < 0.65:
			return easy.pick_random()
		elif roll < 0.9:
			return medium.pick_random()
		else:
			return hard.pick_random()

	elif level <= 19:
		if roll < 0.45:
			return easy.pick_random()
		elif roll < 0.8:
			return medium.pick_random()
		else:
			return hard.pick_random()

	elif level <= 25:
		if roll < 0.2:
			return easy.pick_random()
		elif roll < 0.7:
			return medium.pick_random()
		else:
			return hard.pick_random()

	elif level <= 30:
		if roll < 0.2:
			return easy.pick_random()
		elif roll < 0.6:
			return medium.pick_random()
		else:
			return hard.pick_random()

	else:
		if roll < 0.1:
			return easy.pick_random()
		elif roll < 0.4:
			return medium.pick_random()
		else:
			return hard.pick_random()
