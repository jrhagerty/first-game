extends CanvasLayer

@onready var pause_panel: Control = $panel
@onready var hover: AudioStreamPlayer = $"../Hover"
@onready var click: AudioStreamPlayer = $"../Click"

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pause_panel.hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if $SettingsPanel.visible:
			$SettingsPanel.hide()
			$panel.show()
			return
		
		if get_tree().paused:
			$panel.hide()
			get_tree().paused = false
		else:
			$panel.show()
			get_tree().paused = true

func _sync_sliders() -> void:
	var music := AudioServer.get_bus_index("Music")
	var sfx := AudioServer.get_bus_index("SFX")
	
	$SettingsPanel/CenterContainer/VBoxContainer/MusicSlider.set_value_no_signal(AudioServer.get_bus_volume_linear(music) * 100)
	$SettingsPanel/CenterContainer/VBoxContainer/SFXSlider.set_value_no_signal(AudioServer.get_bus_volume_linear(sfx) * 100)

func toggle_pause() -> void:
	var paused = not get_tree().paused
	get_tree().paused = paused
	pause_panel.visible = paused
	
func _on_restart_button_pressed() -> void:
	click.play()
	SceneTransition.change_scene(get_tree().current_scene.scene_file_path)
	 
func _on_main_menu_button_pressed() -> void:
	click.play()
	SceneTransition.change_scene("res://scenes/main_menu.tscn")

func _on_resume_button_pressed() -> void:
	click.play()
	toggle_pause()

func _on_resume_button_mouse_entered() -> void:
	hover.play()

func _on_restart_button_mouse_entered() -> void:
	hover.play()

func _on_main_menu_button_mouse_entered() -> void:
	hover.play()


func _on_settings_pressed() -> void:
	click.play()
	_sync_sliders()
	$panel.hide()
	$SettingsPanel.show()
	
func _on_back_button_pressed() -> void:
	click.play()
	$SettingsPanel.hide()
	$panel.show()
	
func _on_music_slider_value_changed(value: float) -> void:
	var bus = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_linear(bus, value / 100.0)

func _on_sfx_slider_value_changed(value: float) -> void:
	var bus = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_linear(bus, value / 100.0)

func _on_sfx_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		$SFXPreview.play()
		
func _on_settings_mouse_entered() -> void:
	hover.play()
	
func _on_back_button_mouse_entered() -> void:
	hover.play()

func _on_music_slider_mouse_entered() -> void:
	hover.play()
	
func _on_sfx_slider_mouse_entered() -> void:
	hover.play()
