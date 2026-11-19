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

if (keyboard_check(ord("O"))){
	
	if (Olho && Fio && Agulha && Gato){
		itens_ok = true
		
		array_delete(inventario, Olho_pos, 1); 
		array_delete(inventario, Fio_pos, 1); 
		array_delete(inventario, Agulha_pos, 1); 
		inventario[Gato_pos] = "Senhor Meia Noite - Consertado"
		
	}else{
		if (!itens_ok){
			for (var i = 0; i < array_length(inventario); i++) {
		    var item_atual = inventario[i];
			if (item_atual == "Olho Verde"){
				Olho = true;
				Olho_pos = i;
			}
			if (item_atual == "Fios Soltos"){
				Fio = true;	
				Fio_pos = i
			}
			if (item_atual == "Agulha de Costura"){
				Agulha = true;
				Agulha_pos = i;
			}
			if (item_atual == "Senhor Meia Noite - Rasgado"){
				Gato = true;
				Gato_pos = i;
			}
		}
	}
	}
}