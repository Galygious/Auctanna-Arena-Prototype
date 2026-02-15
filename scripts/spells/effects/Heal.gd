extends "res://scripts/spells/SpellEffect.gd"
class_name HealEffect

@export var heal_amount: float = 15.0

func apply_effect(target: Node, caster: Node) -> void:
	if target == null:
		return
	
	var health_comp = find_health_component(target)
	if health_comp and health_comp.healable:
		health_comp.heal(heal_amount, caster)
		print("[Heal] Healed ", target.name, " for ", heal_amount)

func find_health_component(entity: Node) -> C_Health:
	for child in entity.get_children():
		if child is C_Health:
			return child
		if child.name == "ComponentHandler" or child.name == "Component_Handler":
			for comp in child.get_children():
				if comp is C_Health:
					return comp
	return null
