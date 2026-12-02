if (global.day == 2 or global.day == 3){
	var _player = instance_find(obj_player, 0);
	var stage = (
	    global.Missao_Lyka == "concluida"
	    && global.Missao_Benjamin == "concluida"
	);
	if (global.inte && global.id_max == idd_max) {
	    sprite_index = spr_celina_falando;
	} else {
	    sprite_index = spr_celina_lavando;
	}
	#region ESCOLHER DIÁLOGO

	if (!global.talkCelina) {

	    // Primeira conversa obrigatória
	    idd = 105;
	    idd_max = 116;

	}
	else if (!stage) {

	    // Conversa enquanto as missões não foram concluídas
	    idd = 124;
	    idd_max = 132;

	}
	else {

	    // Conversa final
	    idd = 116;
	    idd_max = 124;

	}

	idd_dialogo_escolha = 0;
	escolha = false;
	idd_escolha1 = 0;
	idd_escolha2 = 0;

	#endregion


	#region CONCLUIR PRIMEIRA CONVERSA

	if (
	    global.id_max == 116
	    && global.id >= 115
	    && global.inte
	) {
	    global.talkCelina = true;
	}

	#endregion


	#region ENTREGAR CHAVE

	if (
	    global.id_max == 124
	    && global.id >= 123
	    && stage
	    && global.talkCelina
	    && global.inte
	) {

	    var has_iten = false;

	    if (_player != noone) {

	        for (var _i = 0; _i < array_length(_player.inventario); _i++) {

	            if (_player.inventario[_i] == iten) {
	                has_iten = true;
	                break;
	            }

	        }

	        if (!has_iten) {
	            array_push(_player.inventario, iten);
	            global.haskey2 = true;
	        }

	    }

	}

	#endregion

	dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2, idd_dialogo_escolha);
} else{
	instance_destroy();
}