extends CharacterBody2D

@export var speed = 350

func _process(delta: float) -> void:
    velocity = Input.get_vector(
        "ui_left", "ui_right", "ui_up", "ui_down"
    )
    position += velocity * speed * delta
