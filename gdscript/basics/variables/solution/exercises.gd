extends RefCounted


func take_damage(health: int, damage: int) -> int:
	var health_left := health
	health_left -= damage
	return health_left
