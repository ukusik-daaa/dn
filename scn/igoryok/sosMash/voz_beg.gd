extends SosIgor


func _vkyl(msg = {}):
	if msg.has("pryg"):
		igoryok.velocity.y = igoryok.PRYG_VEL
		igoryok.move_and_slide()
func _inn_ph_p(delta):
	if !igoryok.is_on_floor():
		igoryok.velocity += igoryok.get_gravity() * delta
	else:
		sosMash.smenSos("beg")
	
	if Input.is_action_just_released("pryg"):
		igoryok.velocity.y *= 0.5 # регуляция высоты прыжка
	
	var dir = 0
	if Input.is_action_pressed("dvizhR"):
		dir = 1
	if Input.is_action_pressed("dvizhL"):
		dir = -1
	
	if dir:
		igoryok.velocity.x = dir * igoryok.skor
		igoryok.razvorot.scale.x = dir
	else:
		igoryok.velocity.x = move_toward(igoryok.velocity.x, 0, igoryok.skor/igoryok.SKOLJZ)
	
	if igoryok.velocity.x == 0:
		sosMash.smenSos("voz")
	
	igoryok.move_and_slide() 
func _vykl():
	pass


func _on_oruzh_mash_oruzh_udar(_kogo: Zhivoe) -> void:
	if sosMash.sosScha == self:
		igoryok.velocity.y = igoryok.PRYG_VEL
