extends Node3D
class_name SpellProjectile

# Projectile that moves toward target and applies effects on hit

@export var speed: float = 15.0
@export var max_lifetime: float = 5.0

var caster: Node = null
var target: Node = null
var effects: Array = []
var lifetime: float = 0.0

func _ready():
	# Collect effect children
	for child in get_children():
		if child is SpellEffect:
			effects.append(child)

func cast(target_node: Node, caster_node: Node) -> void:
	target = target_node
	caster = caster_node
	
	if caster:
		global_position = caster.global_position + Vector3(0, 1, 0)
	
	print("[Projectile] Launched at ", target.name if target else "no target")

func initialize(target_node: Node, caster_node: Node) -> void:
	cast(target_node, caster_node)

func _process(delta: float) -> void:
	lifetime += delta
	if lifetime > max_lifetime:
		queue_free()
		return
	
	if target == null or not is_instance_valid(target):
		queue_free()
		return
	
	# Move toward target
	var target_pos = target.global_position + Vector3(0, 1, 0)
	var direction = (target_pos - global_position).normalized()
	global_position += direction * speed * delta
	
	# Look at target
	look_at(target_pos, Vector3.UP)
	
	# Check if we hit
	if global_position.distance_to(target_pos) < 0.5:
		on_hit()

func on_hit() -> void:
	print("[Projectile] HIT ", target.name)
	
	# Apply all effects to target
	for effect in effects:
		if effect is SpellEffect:
			effect.apply_effect(target, caster)
	
	queue_free()
