class_name GameOverScreen
extends CanvasLayer


func _on_button_pressed() -> void:
    self.hide()
    var main_menu_scene = load("res://main_menu.tscn")
    var menu_instance = main_menu_scene.instantiate()
    get_tree().root.add_child(menu_instance)
    menu_instance.show()
    self.queue_free()
