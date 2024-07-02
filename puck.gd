class_name Puck
extends Area2D

signal hit

@export var speed = 350

var velocity = Vector2(1.0, 1.0)

func _process(delta: float) -> void:
    velocity = Input.get_vector(
        "ui_left", "ui_right", "ui_up", "ui_down"
    )
    position += velocity * speed * delta


func _on_body_entered(body: Node2D) -> void:
    print("BODY ENTERED")
