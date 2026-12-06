extends Control

@onready var money_label: Label = $MarginContainer/VBoxContainer/HBoxContainer/MoneyLabel

var speed_price := 1.00
@onready var speed_button: Button = $MarginContainer/VBoxContainer/HBoxContainer/HBoxContainer/SpeedButton
@onready var speed_label: Label = $MarginContainer/VBoxContainer/HBoxContainer/HBoxContainer/SpeedLabel

@onready var buy_plant_button: Button = $MarginContainer/VBoxContainer/HBoxContainer/HBoxContainer2/BuyPlantButton
@onready var buy_plant_label: Label = $MarginContainer/VBoxContainer/HBoxContainer/HBoxContainer2/BuyPlantLabel


func _process(delta: float) -> void:
	money_label.text = "Money: %.2f" % Global.money
	speed_button.tooltip_text = "Price: %.2f" %speed_price
	speed_label.text = "Speed: %.2f" %Global.plant_speed
	buy_plant_button.tooltip_text = "Price: %.2f" % plant_price
	buy_plant_label.text = "Plants: %.d" % plant_counter

func _on_speed_button_pressed() -> void:
	if Global.money >= speed_price:
		Global.plant_speed *= 1.1
		Global.money -= speed_price
		speed_price *= snapped(1.1, 0.01)

# Spawn another plant
const PLANT = preload("uid://brasvpr0p1xtj")
@onready var grid_container: GridContainer = $MarginContainer/VBoxContainer/ScrollContainer/GridContainer
var plant_price := 1.00
var plant_counter := 1
func _on_buy_plant_button_pressed() -> void:
	if Global.money >= plant_price:
		var new_plant := PLANT.instantiate()
		grid_container.add_child(new_plant)
		Global.money -= plant_price
		plant_price *= snapped(1.1, 0.01)
		plant_counter += 1
