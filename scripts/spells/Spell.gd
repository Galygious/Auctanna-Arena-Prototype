extends Node3D
class_name Spell

# Base spell class - scene-based spell authoring
# Add SpellEffect children to define what the spell does

@export var spell_name: String = "Unnamed Spell"
@export var cooldown: float = 1.0
@export var cast_time: float = 0.0
@export var range: float = 20.0

var caster: Node = null
var target: Node = null

func cast(target_node: Node, caster_node: Node) -> void:
	target = target_node
	caster = caster_node
	
	print("[Spell] ", spell_name, " cast by ", caster.name if caster else "unknown", " at ", target.name if target else "none")
	
	# Apply all SpellEffect children
	for child in get_children():
		if child is SpellEffect:
			child.apply_effect(target, caster)
	
	# Self-destruct after applying effects (unless overridden)
	queue_free()

func initialize(target_node: Node, caster_node: Node) -> void:
	cast(target_node, caster_node)
