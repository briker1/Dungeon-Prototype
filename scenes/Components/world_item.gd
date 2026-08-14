extends Area3D
class_name  WorldItem

@export var resource_refrence : item
@onready var collision := $CollisionShape3D

func _ready() -> void:	
	var targets = get_tree().get_nodes_in_group("Shader")
	var color = get_rarity_color()
	for mesh in targets:
		var materials = mesh.get_surface_override_material(0) as ShaderMaterial
		materials.set_shader_parameter("outline_color",color)


func picked() -> void:
		free()

func get_rarity_color() -> Color:
	
	match resource_refrence.rarity:
		resource_refrence.RARITY.COMMON:
			return Color.WHITE
		resource_refrence.RARITY.UNCOMMON:
			return Color.GREEN
		resource_refrence.RARITY.RARE:
			return Color.CORNFLOWER_BLUE
		resource_refrence.RARITY.EPIC:
			return Color.MEDIUM_PURPLE
		resource_refrence.RARITY.LEGENDARY:
			return Color.GOLD
		_:
			return Color.WHITE
			
			
