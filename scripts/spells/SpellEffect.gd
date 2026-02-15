extends Node
class_name SpellEffect

# Base class for all spell effects
# Override apply_effect() in subclasses

func apply_effect(target: Node, caster: Node) -> void:
	pass  # Override in subclass

func get_effect_name() -> String:
	return name
