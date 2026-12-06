extends VBoxContainer

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_button_pressed() -> void:
	animation_player.play("grow")
