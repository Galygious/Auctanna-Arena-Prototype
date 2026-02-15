extends "res://scripts/spells/SpellEffect.gd"
class_name HealOverTimeEffect

@export var heal_per_tick: float = 5.0
@export var tick_interval: float = 1.0
@export var duration: float = 6.0

func apply_effect(target: Node, caster: Node) -> void:
	if target == null:
		return
	
	var status_handler = find_status_handler(target)
	if status_handler and status_handler.has_method("add_effect"):
		var effect_data = {
			"name": "Regeneration",
			"type": "hot",
			"heal": heal_per_tick,
			"interval": tick_interval,
			"duration": duration,
			"caster": caster
		}
		status_handler.add_effect(effect_data)
		print("[HoT] Applied regeneration to ", target.name)

func find_status_handler(entity: Node) -> Node:
	for child in entity.get_children():
		if child.name == "C_StatusEffectHandler":
			return child
		if child.name == "ComponentHandler" or child.name == "Component_Handler":
			for comp in child.get_children():
				if comp.name == "C_StatusEffectHandler":
					return comp
	return null
