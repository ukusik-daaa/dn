extends SosIgor


func _vkyl(msg = {}):
	if msg.has("vEbaLiPos"):
		var mnozh = 1
		if igoryok.position.x - msg.vEbaLiPos < 0:
			mnozh = -1
		igoryok.velocity = Vector2(igoryok.skor * mnozh, igoryok.PRYG_VEL)
	
	igoryok.move_and_slide()
	
	igoryok.anm.play("voz")
func _inn_ph_p(delta):
	if !igoryok.is_on_floor():
		igoryok.velocity += igoryok.get_gravity() * delta
	else:
		sosMash.smenSos("beg")
	
	if Input.is_action_just_pressed("dvizhVN"):
		sosMash.smenSos("voz_beg")
	
	igoryok.move_and_slide()
func _vykl():
	pass
