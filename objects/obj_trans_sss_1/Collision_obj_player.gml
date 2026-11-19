if (keyboard_check_pressed(ord("X")) & !global.stun){
	if (key){
		room_goto(s);
	} else{
		global.inte = true
		global.id = idd;
		global.id_max = idd_max;
	}
}

