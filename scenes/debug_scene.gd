extends Node
@onready var player = %debugPlayer
@onready var healthBar = %HealthUi
@onready var healthcom = $debugPlayer/HealthComponent
var healthbarprog : float = 0.0
var healthbarShader : ShaderMaterial
var equipement 
var stats

func _ready() -> void:
	healthbarShader = healthBar.material
	stats = player.get_node("StatsComponent")
	equipement = player.get_node("EquipementComponent")
	var nav_agent := $Node3D/NavigationRegion3D
	for i in 5:
		await get_tree().physics_frame
	
	for room in %NavigationRegion3D.get_children():
		print("ROOM POSTION",room.global_position)
		nav_agent.target_position = room.global_position + Vector3(0.0,0.25,0.0)
		
		
		print(nav_agent.is_target_reachable())
		

func _process(delta: float) -> void:
	if healthbarShader and healthcom:
		healthbarprog = lerpf(healthbarprog,float(healthcom.health)/float(healthcom.max_health),delta * 10)
		
		print(healthbarprog)
		healthbarShader.set_shader_parameter("fV",healthbarprog)
	%Label.text = """%d FPS (%.2f mspf)

Currently rendering:
%d objects
%dK primitive indices
%d draw calls
""" % [
	Engine.get_frames_per_second(),
	1000.0 / Engine.get_frames_per_second(),
	RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME),
	roundi(RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME) * 0.001),
	RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME),
]
	var armor : String = ""
	var weapon : String = ""
	if equipement.armor_slot != null:
		armor = equipement.armor_slot.item_name
	if equipement.weapon_slot != null:
		weapon = equipement.weapon_slot.item_name
	%Label2.text = """

STATS:
%d ATTACK
%d HEALTH
%d DEFENSE
%d MANA
%f SPEED
%d STAMINA
EQUIPEMENT:
%s ARMOR
%s WEAPON
""" % [
	stats.total_attack,
	stats.total_health,
	stats.total_defense,
	stats.total_mana,
	stats.total_speed,
	stats.total_stamina,
	armor,
	weapon
]
