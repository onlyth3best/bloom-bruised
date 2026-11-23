extends Control
@onready var anim = $start/AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_pressed("quit"):
		get_tree().quit()
	if Input.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://_SCENES_/main.tscn")

# - - - - - - - - - - - - - - - - - #
#wheeeee start animations
func _on_start_mouse_entered() -> void:
	anim.play("hover")


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://_SCENES_/main.tscn")
