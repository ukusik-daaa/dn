extends SosIgor


func _vkyl(_msg = {}):
	pass
func _inn_ph_p(_delta):
	if !igoryok.is_on_floor():
		sosMash.smenSos("voz_beg")
	
	var dir = 0
	if Input.is_action_pressed("dvizhR"):
		dir = 1
	if Input.is_action_pressed("dvizhL"):
		dir = -1
	if Input.is_action_just_pressed("pryg"):
		sosMash.smenSos("voz_beg", {"pryg" = "ы"})
	
	if dir:
		igoryok.velocity.x = dir * igoryok.skor
		igoryok.razvorot.scale.x = dir
	else:
		igoryok.velocity.x = move_toward(igoryok.velocity.x, 0, igoryok.skor/igoryok.SKOLJZ)
	
	if igoryok.velocity.x == 0:
		sosMash.smenSos("spk")
	
	igoryok.move_and_slide()
func _vykl():
	pass
