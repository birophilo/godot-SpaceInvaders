class_name MainMenu
extends CanvasLayer


func _on_button_pressed() -> void:
    self.hide()
    var board_scene = load("res://gameboard.tscn")
    var board_instance = board_scene.instantiate()
    get_tree().root.add_child(board_instance)
    board_instance.show()
