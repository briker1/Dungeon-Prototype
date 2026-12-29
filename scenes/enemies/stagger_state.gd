extends AIstate

@export var stagger_timer : float = 0.0
@export var knockback_stength : float = 5.0
@export var hurtbox : HurtBoxComponent


func enter() -> void:
	enemy.model.scale = Vector3(0.5, 1.5, 0.5)
	enemy = owner
	stagger_timer = 1.2
	enemy.velocity = Vector3.ZERO
	enemy.velocity = (enemy.global_position - player.global_position).normalized() * 5.0
	enemy.velocity.y = 0.0
	state_machine.animationPlayer.play("Hit_B",-1,0.8)
	hurtbox.get_child(0).disabled = true
	%hitSound.play()
func physics_update(delta: float) -> void:
	#if enemy.is_visible_in_tree():
		#enemy.hide()
	#else:
		#enemy.show()
	enemy.model.scale = lerp(enemy.model.scale,Vector3(1,1,1),delta * 10)
	enemy.velocity.x = lerpf(enemy.velocity.x,0,delta * 2)
	enemy.velocity.z = lerpf(enemy.velocity.z,0,delta * 2)
	stagger_timer -= delta
	if stagger_timer <= 0.0:
		hurtbox.get_child(0).disabled = false
		check_transitions()
		
		
		
		
		

func check_transitions() -> void:
	if player:
		state_machine.transation_to($"../ChasesState")
	else:
		state_machine.transation_to($"../IdleState")
