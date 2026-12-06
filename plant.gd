extends VBoxContainer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var button: Button = $Button
@onready var texture_rect: TextureRect = $TextureRect


var plant_state := "Not grown"
func _on_button_pressed() -> void:
	animation_player.speed_scale = Global.plant_speed
	# Grow plant
	if plant_state == "Not grown":
		animation_player.play("grow")
		button.text = "Growing"
		button.disabled = true
		plant_state = "Grown"
	
	# Harvest plant
	elif plant_state == "Grown":
		texture_rect.texture = null
		Global.money += 1
		button.text = "Plant"
		plant_state = "Not grown"
	
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	button.disabled = false
	button.text = "Harvest"



# 	Global.money += 1
