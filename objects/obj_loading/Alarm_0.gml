if array_length(textures) > 0
{
	texture_prefetch(textures[0])
	array_shift(textures)
}
else
{
	var _e = function(_obj){if !instance_exists(_obj) instance_create(0,0,_obj)}
	_e(obj_shell)
	_e(obj_handlerAfterimage)
	_e(obj_handlerAudio)
	_e(obj_handlerCamera)
	_e(obj_handlerGameUI)
	_e(obj_handlerInput)
	_e(obj_handlerMusic)
	_e(obj_handlerPause)
	_e(obj_player)
	room_goto(Mainmenu)
	exit
}
alarm[0] = 1
prg = (1 - (array_length(textures) / texturesMax))*445.36