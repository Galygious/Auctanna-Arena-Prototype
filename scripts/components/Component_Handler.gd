extends Node3D
class_name ComponentHandler

# Use an export array of ComponentBase resources
@export var Component_Behaviors : Array[Component_Behavior] = []

func add_behavior(behavior: Component_Behavior) -> void:
    Component_Behaviors.append(behavior)

func _ready():
    # Initialize components or perform additional setup as needed
    pass
