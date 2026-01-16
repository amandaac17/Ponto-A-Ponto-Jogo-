extends TextureRect


#
#func _ready():
	#print("[MainMenu] pedindo conexão via ClientLogic")
	#ClientLogic.connect_with_retry("127.0.0.1", 8080)
#


func _ready():
	
	var host := _get_arg_str("--host", "127.0.0.1")
	var port := _get_arg_int("--port", 8080)
	
	if ClientLogic.is_connected_to_server():
		print("[MainMenu] Cliente já está conectado. ")
		return

	print("[MainMenu] pedindo conexão via ClientLogic -> ", host, ":", port)
	ClientLogic.connect_with_retry(host, port)


func _get_arg_str(key: String, default_value: String) -> String:
	var args := OS.get_cmdline_args()
	for i in range(args.size() - 1):
		if args[i] == key:
			return str(args[i + 1])
	return default_value


func _get_arg_int(key: String, default_value: int) -> int:
	var args := OS.get_cmdline_args()
	for i in range(args.size() - 1):
		if args[i] == key:
			return int(args[i + 1])
	return default_value




func _on_criar_sala_pressed() -> void:
	Global.pending_action = "create"
	get_tree().change_scene_to_file("res://scenes/RoomConfig.tscn")


func _on_entrar_sala_pressed() -> void:
	Global.pending_action = "join"
	get_tree().change_scene_to_file("res://scenes/PlayerProfile.tscn")
