extends Node

var tween: Tween
var cutscene_running: bool

func _ready() -> void:
	cutscene_running = true
	$UI/Fader.show()
	$UI/MainMenu.hide()
	# Start the cutscene
	$UI/PhotoCredits.text = "Diego Delso, [url=http://delso.photo/]delso.photo[/url], License [url=https://creativecommons.org/licenses/by-sa/4.0/legalcode]CC BY-SA[/url]"
	tween = get_tree().create_tween()
	tween.tween_property($Camera2D, "position:y", -2180, 6.0)
	tween.parallel().tween_property($UI/Fader, "modulate:a", 0.0, 2.0)
	for i in range(4):
		tween.tween_property($Camera2D, "offset:y", 2.0, 0.1)
		tween.tween_property($Camera2D, "offset:y", 0.0, 0.1)
	tween.tween_property($Camera2D, "position:y", 450, 5.0)
	tween.parallel().tween_property($UI/Fader, "modulate:a", 1.0, 0.2)
	tween.tween_callback(show_main_menu)

func show_main_menu() -> void:
	cutscene_running = false
	$Camera2D.position.y = 450
	$UI/Fader.modulate.a = 1.0
	tween = get_tree().create_tween()
	tween.tween_property($UI/Fader, "modulate:a", 0.0, 0.5)
	tween.parallel().tween_callback($UI/MainMenu.show)
	tween.parallel().tween_callback($UI/PhotoCredits.hide)
	tween.tween_callback($UI/MainMenu/ButtonsContainer/StartButton.grab_focus)
	tween.parallel().tween_callback($UI/Fader.hide)


func _unhandled_key_input(_event: InputEvent) -> void:
	# Skip cutscene
	if cutscene_running:
		var temp_tween = get_tree().create_tween()
		temp_tween.tween_property($UI/Fader, "modulate:a", 1.0, 0.5)
		temp_tween.tween_callback(tween.kill)
		temp_tween.tween_callback(show_main_menu)


func _on_start_button_pressed() -> void:
	pass # Replace with function body.


func _on_options_button_pressed() -> void:
	pass # Replace with function body.


func _on_quit_button_pressed() -> void:
	$UI/Fader.show()
	tween = get_tree().create_tween()
	tween.tween_property($UI/Fader, "modulate:a", 1.0, 0.5)
	tween.tween_callback(get_tree().quit)


func _on_button_focus_entered() -> void:
	$AudioPlayers/UISelect.play()
