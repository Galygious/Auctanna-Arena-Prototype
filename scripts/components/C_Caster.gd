extends Node
class_name C_Caster

# Local casting component - no networking

@export var owner_entity: Node3D

func _ready():
	if owner_entity == null:
		owner_entity = get_parent().get_parent()  # ComponentHandler -> Entity

func cast_spell(spell_scene: PackedScene, target: Node) -> bool:
	if spell_scene == null:
		return false
	
	var spell = spell_scene.instantiate()
	get_tree().current_scene.add_child(spell)
	
	# Call cast with (target, caster) signature
	if spell.has_method("cast"):
		spell.cast(target, owner_entity)
	elif spell.has_method("initialize"):
		spell.initialize(target, owner_entity)
	
	print("[C_Caster] Cast spell: ", spell.name, " at target: ", target.name if target else "none")
	return true

func get_caster() -> Node3D:
	return owner_entity
