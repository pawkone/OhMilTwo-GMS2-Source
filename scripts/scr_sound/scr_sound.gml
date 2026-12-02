global.music = -4
global.musicAsset = -4
global.musicOld = -4
global.musicMult = -4
global.musicMultOld = -4
global.musicFade = 1
function scr_soundeffect(_sfx, _pitch = 1, _loop = false)
{
	var _id = -4
	if audio_exists(_sfx)
	{
		var _id = audio_play_sound(_sfx, 1, _loop)
		audio_sound_pitch(_id, _pitch)
	}
	return _id
}
function scr_music(_sfx, fadein = false, _savepos = false)
{
	global.musicFade = 1
	var _pos = 0
	if fadein
	{
		global.musicFade = 0
		if audio_is_playing(global.musicOld)
			audio_stop_sound(global.musicOld)
		if audio_is_playing(global.music)
			global.musicOld = global.music
		else
			global.musicOld = -4
		global.musicMultOld = global.musicMult
		_pos = _savepos ? audio_sound_get_track_position(global.music) : 0
		global.music = -4
	}
	else if audio_is_playing(global.music)
	{
		_pos = _savepos ? audio_sound_get_track_position(global.music) : 0
		audio_stop_sound(global.music)
	}
	global.musicAsset = _sfx
	if audio_exists(global.musicAsset)
	{
		global.musicMult = audio_sound_get_gain(global.musicAsset)
		global.music = audio_play_sound(global.musicAsset, 10, 1, 0, _pos, 1)
	}
	else
	{
		global.musicMult = 1
		global.music = -4
	}
	return global.music
}