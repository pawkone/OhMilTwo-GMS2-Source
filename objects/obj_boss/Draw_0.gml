var _sin = ((sin(current_time/200)/1.5)+1.33)*1.33, _ox = x, _oy = y
gpu_set_blendmode(bm_add)
for (var i = 0; i < 24; i++)
{
	x = _ox + random_range(-_sin,_sin) + sin((current_time * 0.005) + (1.33 * i)) * _sin * i
	y = _oy + random_range(-_sin,_sin) + cos((current_time * 0.005) + (1.1 * i)) * _sin * i
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_red, image_alpha * abs(sin((current_time * 0.005) + (5 * i))) * _sin * 0.15)
}
gpu_set_blendmode(bm_normal)
x = _ox + random_range(-_sin,_sin)
y = _oy + random_range(-_sin,_sin)
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha)
x = _ox
y = _oy
buffer_effect--
if buffer_effect <= 0
{
	buffer_effect = irandom_range(1,13)
	with create_particleStatic(spr_kungfueffect,x+random_range(-45,45),y+random_range(-65,65),1,depth-1)
	{
		image_xscale = random_range(0.1,0.3)
		image_yscale = image_xscale
		vsp = -random_range(1,4)
	}
}