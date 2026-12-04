if (other.state == scr_player_grab || other.state == scr_player_hammerattack)
{
    with (other)
    {
		if !scr_solid(other.x, y)
		{
	        x = other.x;
			if !scr_solid(x, other.y)
				y = other.y;
		}
        state = scr_player_coconut_intro;
        sprite_index = spr_player_coconut_intro;
        image_index = 0;
		scr_transfotip(lang_get_phrase("tip_transfo_coconutgun"));
    }
    
    instance_destroy();
}
