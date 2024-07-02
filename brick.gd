extends StaticBody2D

func hit():
    print("GOT HIT")
    self.queue_free()
