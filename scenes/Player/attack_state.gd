extends State




func enter() -> void:
	owner.get_node("AnimationPlayer").play("attack")
	print("Here ATTACK ENTER")
	
func physics_update(delta: float) -> void:
	var player : CharacterBody3D = owner
	var attackCollision = player.get_node("AttackCollision")
	
	if Input.is_action_just_pressed("attack") and attackCollision.disabled:
		
		attackCollision.disabled = false
		attackCollision.get_node("AttackTimer").start()
		return
		
	print("Here ATTACK PHYSICS")

func _on_attack_timer_timeout() -> void:
	owner.get_node("AttackCollision").disabled = true
	state_machine.transation_to($"../IdleState")
