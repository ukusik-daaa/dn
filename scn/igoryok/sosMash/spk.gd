extends SosIgor


func _vkyl(_msg = {}):
	pass
func _inn_ph_p(_delta):
	if !igoryok.is_on_floor():
		sosMash.smenSos("voz")
	if Input.is_action_pressed("dvizhVN"):
		sosMash.smenSos("beg")
	if Input.is_action_just_pressed("pryg"):
		sosMash.smenSos("voz", {"pryg" = "ы"})
func _vykl():
	pass
