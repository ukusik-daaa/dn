extends Area2D


var igorVZonje = false


func _ready() -> void:
	body_entered.connect(_on_JA_SAM_body_entered)
	body_exited.connect(_on_JA_SAM_body_exited)


func _on_JA_SAM_body_entered(_body:Node2D):
	igorVZonje = true
func _on_JA_SAM_body_exited(_body:Node2D):
	igorVZonje = false
