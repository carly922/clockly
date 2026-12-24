extends Node

var config = ConfigFile.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	var load_config = config.load("user://settings.ini")
	
	if load_config != OK:
		return


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# toggles date format
func _on_date_toggle_item_selected(index: int) -> void:
	match index:
		0:
			config.set_value("Settings", "date_format", 0)
		1:
			config.set_value("Settings", "date_format", 1)
		2:
			config.set_value("Settings", "date_format", 2)
		3:
			config.set_value("Settings", "date_format", 3)
	config.save("user://settings.ini")


# toggles year visibility
func _on_check_box_toggled(toggled_on: bool) -> void:
	match toggled_on:
		true:
			print("year true")
			config.set_value("Settings", "toggle_year", true)
		false:
			print("year false")
			config.set_value("Settings", "toggle_year", false)
	config.save("user://settings.ini")


# toggles separator for numerated date formats
func _on_separator_item_selected(index: int) -> void:
	match index:
		0:
			print("separator 0 selected")
			config.set_value("Settings", "separator_format", 0)
		1:
			print("separator 1 selected")
			config.set_value("Settings", "separator_format", 1)
		2:
			print("separator 2 selected")
			config.set_value("Settings", "separator_format", 2)
	config.save("user://settings.ini")
