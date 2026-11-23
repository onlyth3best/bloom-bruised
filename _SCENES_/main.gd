extends Node3D

@onready var creak: AudioStreamPlayer3D = $Node3D/creak

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_pressed("quit"):
		get_tree().quit()

func _on_creak_area_body_entered(_body: Node3D) -> void:
	creak.play()
	print("area enteredddd")
