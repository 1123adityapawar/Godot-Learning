extends Node2D

@onready var scene_tree := get_tree()
@export var level_select_scene: PackedScene


func _get_configuration_warnings():
	return "ERR! Next level scene is empty" if not level_select_scene else ""


func _on_play_button_down():
	scene_tree.change_scene_to_packed(level_select_scene)


func _on_exit_button_down():
	scene_tree.quit()
