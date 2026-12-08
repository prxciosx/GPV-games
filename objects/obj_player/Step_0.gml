if (!global.stun){
	image_speed = 1;
	
	var move = (keyboard_check(ord("D")) || keyboard_check(vk_right)) 
		- (keyboard_check(ord("A")) || keyboard_check(vk_left));
		
	var movey = (keyboard_check(ord("S")) || keyboard_check(vk_down)) 
		- (keyboard_check(ord("W")) || keyboard_check(vk_up));

	if (move != 0){
		image_xscale = move;
	}

	if (move != 0 || movey != 0){
		state = "walking";
	} else {
		state = "idle";
	}

	hspd = move * spd;
	vspd = movey * spd;

	#region COLISÃO HORIZONTAL
	if (!place_meeting(x + hspd, y, obj_block)){
		x += hspd;
	} else {
		while (!place_meeting(x + sign(hspd), y, obj_block)){
			x += sign(hspd);
		}
	}
	#endregion

	#region COLISÃO VERTICAL
	if (!place_meeting(x, y + vspd, obj_block)){
		y += vspd;
	} else {
		while (!place_meeting(x, y + sign(vspd), obj_block)){
			y += sign(vspd);
		}
	}
	#endregion

} else {
	image_speed = 0;
}

if (keyboard_check(vk_anykey)){
	global.ini = false;
}

switch (state){
	case "idle":
		sprite_index = spr_playeridle;
	break;

	case "walking":
		sprite_index = spr_player;
	break;
}
