extends Node
class_name C_Health

# Local health component - signal based

signal health_changed(current: float, maximum: float)
signal died()

@export var max_health: float = 100.0
var health: float = 100.0

var burnable: bool = true
var healable: bool = true
var is_dead: bool = false

func _ready():
	health = max_health

func take_damage(amount: float, source: Node = null) -> void:
	if is_dead:
		return
	
	health -= amount
	health = max(health, 0)
	
	print("[C_Health] ", get_parent().get_parent().name, " took ", amount, " damage. HP: ", health, "/", max_health)
	emit_signal("health_changed", health, max_health)
	
	if health <= 0:
		die()

func heal(amount: float, source: Node = null) -> void:
	if is_dead or not healable:
		return
	
	health += amount
	health = min(health, max_health)
	
	print("[C_Health] ", get_parent().get_parent().name, " healed for ", amount, ". HP: ", health, "/", max_health)
	emit_signal("health_changed", health, max_health)

func die() -> void:
	if is_dead:
		return
	is_dead = true
	print("[C_Health] ", get_parent().get_parent().name, " DIED!")
	emit_signal("died")

func get_health_percent() -> float:
	return health / max_health if max_health > 0 else 0.0

func is_alive() -> bool:
	return not is_dead
