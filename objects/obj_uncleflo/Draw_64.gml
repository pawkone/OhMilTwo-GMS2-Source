if textOld != text
{
	textOld = text
	draw_set_font(global.npcfont)
	draw_set_halign(fa_left)
	draw_textEX(0, -90000, text, 820)
	borderscaleYmult = (ds_map_find_value(global.textCache, $"{text}_{draw_get_font()}")[2]+64)/140.16
	if surface_exists(surf)
		surface_resize(surf, 896, ceil(140.16 * borderscaleYmult))
	else
		surf = surface_create(896, ceil(140.16 * borderscaleYmult))
	borderY = -140.16 * borderscaleYmult //revert position, no peeking!
}

if borderY < -140.16 * borderscaleYmult exit

if !surface_exists(surf)
	surf = surface_create(896, ceil(140.16 * borderscaleYmult))
surface_set_target(surf)
draw_clear_alpha(c_white, 0)
draw_sprite_ext(spr_npcborder, 1, 0, 0, 9.333333, 1.45 * borderscaleYmult, 0, c_white, 1)
gpu_set_blendmode(bm_min)
draw_sprite_tiled(boxart, 0, current_time/(1000/60)*0.5, current_time/(1000/60)*-0.5)
gpu_set_blendmode(bm_normal)
surface_reset_target()
draw_surface(surf, borderX, borderY)
draw_sprite_ext(spr_npcborder, 0, borderX, borderY, 9.333333, 1.45 * borderscaleYmult, 0, c_white, 1)
draw_set_colour(c_black)
draw_set_font(global.npcfont)
draw_set_halign(fa_left)
draw_textEX(borderX + 16, borderY + 10, text, 820)
draw_set_colour(c_white)
