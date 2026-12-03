if (!place_meeting(x,y,obj_npc_benjamin)){
	var _player = instance_find(obj_player, 0);
	dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2,idd_dialogo_escolha);

	if (global.id_dialogo_escolha == idd_dialogo_escolha && global.escolheu){
		for (var _i = 0; _i < array_length(_player.inventario); _i++) {

	        if (_player.inventario[_i] == iten) {
	            has_iten = true;
	            break;
	        }
	    }

	    // Adiciona somente se não existir
	    if (!has_iten) {
	        array_push(_player.inventario, iten);
	    }
	}
}