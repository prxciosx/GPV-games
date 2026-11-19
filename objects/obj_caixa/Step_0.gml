if (place_meeting(x,y,obj_player) && keyboard_check_pressed(ord("X"))) {
    
	global.missao_progresso++;
	
	if (global.missao_progresso >= global.missao_total) {
	    global.missao++;
	}

	instance_destroy();

}