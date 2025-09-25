extends Node2D

func _ready() -> void:
	update_red_click_upgrade1_cost()
	update_red_click_upgrade2_cost()
	update_red_total_tooltip()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_main_game_tab_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_game.tscn")

func update_red_click_upgrade1_cost():
	$upgrade_buttons/red_click_upgrade1.text = "+1 More Red Per Click\nCost: " + str(global.red_click_upgrade1_cost)

func _on_red_click_upgrade_1_pressed() -> void:
	if global.red_total >= global.red_click_upgrade1_cost:
		global.red_total -= global.red_click_upgrade1_cost
		global.red_base += 1
		global.red_click_upgrade1_cost *= 2
		update_red_click_upgrade1_cost()
		update_red_total_tooltip()



func update_red_total_tooltip():
	$upgrade_buttons/red_click_upgrade1.tooltip_text = "Total Reds: " + str(global.red_total)
	$upgrade_buttons/red_click_upgrade2.tooltip_text = "Total Reds: " + str(global.red_total)


func update_red_click_upgrade2_cost():
	$upgrade_buttons/red_click_upgrade2.text = "+1 Red Click Multiplier\nCost: " + str(global.red_click_upgrade2_cost)

func _on_red_click_upgrade_2_pressed() -> void:
	if global.red_total >= global.red_click_upgrade2_cost:
		global.red_total -= global.red_click_upgrade2_cost
		global.red_mult += 1
		global.red_click_upgrade2_cost *= 4
		update_red_total_tooltip()
		update_red_click_upgrade2_cost()
