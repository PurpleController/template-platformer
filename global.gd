extends Node

var die: int = 0
var restart: int = 0


func _ready() -> void:
	var args := OS.get_cmdline_args()
	var user_args := OS.get_cmdline_user_args()
	if _has_secret_flag(args) or _has_secret_flag(user_args):
		_go_to_secret.call_deferred()


func _has_secret_flag(args: PackedStringArray) -> bool:
	for arg in args:
		if arg == "--secret" or arg == "secret" or arg.begins_with("--secret="):
			return true
	return false


func _go_to_secret() -> void:
	var current := get_tree().current_scene
	if current and current.scene_file_path == "res://secret.tscn":
		return
	get_tree().change_scene_to_file("res://secret.tscn")
