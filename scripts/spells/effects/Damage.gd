extends "res://scripts/spells/SpellEffect.gd"
class_name DamageEffect

@export var damage_amount: float = 10.0

func apply_effect(target: Node, caster: Node) -> void:
	if target == null:
		return
	
	# Find C_Health component
	var health_comp = find_health_component(target)
	if health_comp:
		health_comp.take_damage(damage_amount, caster)
		print("[Damage] Applied ", damage_amount, " damage to ", target.name)

func find_health_component(entity: Node) -> C_Health:
	# Try direct child
	for child in entity.get_children():
		if child is C_Health:
			return child
		# Check in ComponentHandler
		if child.name == "ComponentHandler" or child.name == "Component_Handler":
			for comp in child.get_children():
				if comp is C_Health:
					return comp
	return null
