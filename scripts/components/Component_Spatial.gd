extends Node3D
class_name Component_Spatial3D

@export var component_behavior: Component_Behavior:
    set(value): set_component_behavior(value)

func set_component_behavior(value: Resource):
    component_behavior = value
    # Initialize or update the component based on the new behavior resource
    if component_behavior:
        initialize_behavior()

func initialize_behavior():
    # Here you would initialize or apply the behavior defined in the resource
    # This could involve setting properties, starting animations, or anything else
    # defined by your resource.
    pass

# You can add generic functionality here that might be relevant to all components,
# such as a function to update position based on game logic, visual effects, etc.
