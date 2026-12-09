extends Node

const SAVE_PATH = "user://audio_prefs.cfg"

func _ready() -> void:
	var config := ConfigFile.new()
	
	if config.load(SAVE_PATH) != OK:
		return
		
	for name in ["Music", "SFX"]:
		var bus := AudioServer.get_bus_index(name)
		
		if bus >= 0:
			var volume := float(config.get_value("audio", name, AudioServer.get_bus_volume_linear(bus)))
			AudioServer.set_bus_volume_linear(bus, clampf(volume, 0.0, 1.0))
			
func save() -> void:
	var config := ConfigFile.new()
		
	for name in ["Music", "SFX"]:
		var bus := AudioServer.get_bus_index(name)
			
		if bus >= 0:
			config.set_value("audio", name, AudioServer.get_bus_volume_linear(bus))
		
	var error := config.save(SAVE_PATH)
	if error != OK:
		push_warning("Couldn't save audio settings.")
