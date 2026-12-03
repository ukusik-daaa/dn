extends SosIgor


func _vkyl(msg = {}):
	if msg.has("pryg"):
		igoryok.velocity.y = igoryok.PRYG_VEL
		igoryok.move_and_slide()
func _inn_ph_p(delta):
	if !igoryok.is_on_floor():
		igoryok.velocity += igoryok.get_gravity() * delta
	else:
		sosMash.smenSos("spk")
	
	if Input.is_action_pressed("dvizhVN"):
		sosMash.smenSos("voz_beg")
	if Input.is_action_just_released("pryg"):
		igoryok.velocity.y *= 0.5 # регуляция высоты прыжка
	
	igoryok.move_and_slide() 
func _vykl():
	pass


func _on_oruzh_mash_oruzh_udar(_kogo: Zhivoe) -> void:
	if sosMash.sosScha == self:
		igoryok.velocity.y = igoryok.PRYG_VEL
