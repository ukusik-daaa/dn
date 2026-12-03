extends Zhivoe
class_name Vrag


var igoryok:Igor



func _zdoh():
	queue_free()


#func _on_atk_zona_body_entered(body: Node2D) -> void:
	#atakovat(body, URON)

func _on_ship_atk_body_entered(_body: Node2D) -> void:
	vEba(SHIP_URON * 2, null)
