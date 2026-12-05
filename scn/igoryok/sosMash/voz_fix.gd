extends SosIgor


func _vkyl(msg = {}):
	pass
func _inn_ph_p(delta):
	if !igoryok.is_on_floor():
		igoryok.velocity += igoryok.get_gravity() * delta
	
	if igoryok.velocity.x != 0:
		igoryok.velocity.x = move_toward(igoryok.velocity.x, 0, igoryok.skor/igoryok.SKOLJZ)
	
	igoryok.move_and_slide() 
func _vykl():
	pass
