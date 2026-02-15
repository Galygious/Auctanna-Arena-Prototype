extends "res://scripts/spells/SpellEffect.gd"
class_name BlankEffect

# Template effect - copy and modify for new effects

func apply_effect(target: Node, caster: Node) -> void:
	if target == null:
		return
	
	# Your effect logic here
	print("[BlankEffect] Applied to ", target.name)
