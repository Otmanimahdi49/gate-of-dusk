extends Area2D

func _on_body_entered(_body):
	print("Coin collected!")
	queue_free()
