extends AIstate

@export var hitbox : HitBoxcomponent
@export var hurtbox : HurtBoxComponent 

func enter() -> void:
	enemy.velocity = Vector3.ZERO
