function dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2, idd_dialogo_escolha){
	if (place_meeting(x,y,obj_player) && keyboard_check_pressed(ord("X")) && !global.stun){
		global.inte = true
		global.id = idd;
		global.id_max = idd_max;		
		
		if (escolha){
			global.escolha = escolha;
			global.id_escolha1 = idd_escolha1;
			global.id_escolha2 = idd_escolha2;
			global.id_dialogo_escolha = idd_dialogo_escolha;
		}
	}	
}