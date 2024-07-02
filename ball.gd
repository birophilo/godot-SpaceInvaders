extends CharacterBody2D

var direction = Vector2.ZERO

func _ready():
    direction = Vector2(250,350)

func _physics_process(delta: float) -> void:
    var collision = self.move_and_collide(direction * delta)
    if collision:
        var reflect = collision.get_remainder().bounce(collision.get_normal())
        direction = direction.bounce(collision.get_normal())
        self.move_and_collide(reflect)
        
        print(collision.get_collider().name)
        
        if collision.get_collider().is_in_group("bricks"):
            collision.get_collider().hit()
