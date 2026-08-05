extends Area3D
class_name  WorldItem

@export var resource_refrence : item

func _ready() -> void:
	var material := $MeshInstance3D.get_surface_override_material(0) as StandardMaterial3D
	material.next_pass.set_shader_parameter("outline_color",get_rarity_color())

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
			
			
