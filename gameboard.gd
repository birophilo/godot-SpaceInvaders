class_name Gameboard
extends Node2D

@onready var ball:= $Ball as CharacterBody2D
@onready var brick = preload("res://brick.tscn")


var rows = 5
var cols = 10


func _ready():
    set_bricks()
    
func set_bricks():
    var brick_num = 0
    for i in range(rows):
        for j in range(cols):
            var br = brick.instantiate()
            print(br.position)
            br.position = Vector2(100 + 70 * (j), 70 + 50 * i)
            add_child(br)


func _process(delta: float) -> void:
    if ball.global_position.y > 800:
        var game_over_screen = load("res://game_over_screen.tscn")
        var game_over_instance = game_over_screen.instantiate()
        get_tree().root.add_child(game_over_instance)
        game_over_instance.show()
        self.queue_free()
