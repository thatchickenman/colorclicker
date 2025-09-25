extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_red_total()
	update_red_button_per_click()

func _on_upgrades_tab_button_pressed() -> void:
	get_tree().change_scene_to_file("res://upgrades_tab.tscn")

func update_red_total():
	$color_buttons/red_button.text = "Total Reds: " + str(global.red_total)

func _on_red_button_pressed() -> void:
	global.red_total += global.red_base * global.red_mult
	update_red_total()

func update_red_button_per_click():
	$color_buttons/red_button.tooltip_text = "+" + str(global.red_base * global.red_mult) + " Red Per Click"
