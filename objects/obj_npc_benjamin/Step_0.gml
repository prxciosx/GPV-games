var _player = instance_find(obj_player, 0);
if (global.day == 2 or global.day == 3 or global.day == 7){

	switch (global.Missao_Benjamin){

		// INÍCIO DA MISSÃO
		case "":

			idd = 56;
			idd_max = 68;
			idd_dialogo_escolha = 67;

			escolha = true;

			idd_escolha1 = 68;
			idd_escolha2 = 69;

			dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2, idd_dialogo_escolha);

			if (global.id_dialogo_escolha == idd_dialogo_escolha && global.escolheu){
				global.Missao_Benjamin = "aceita";
			}

		break;


		// MISSÃO ACEITA
		case "aceita":

			var encontrou = false;
			
			if ( global.id_max == idd_max){
				for (var i = 0; i < array_length(obj_player.inventario); i++) {
					var item_atual = obj_player.inventario[i];

					if (item_atual == itens_missao){
						array_delete(obj_player.inventario, i, 1);
						encontrou = true;
						break;
					}
				}
			}

			if (encontrou){
				if (global.inte && global.id_max == idd_max && global.id >= idd_max){
					global.Missao_Benjamin = "concluida";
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
			else{
				idd = 72;
				idd_max = 74;
				idd_dialogo_escolha = 0;

				escolha = false;

				idd_escolha1 = 0;
				idd_escolha2 = 0;

				dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2, idd_dialogo_escolha);
			}

		break;


		// MISSÃO CONCLUÍDA
		case "concluida":

			idd = 75;
			idd_max = 88;
			idd_dialogo_escolha = 0;

			escolha = false;

			idd_escolha1 = 0;
			idd_escolha2 = 0;

			dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2, idd_dialogo_escolha);
			global.Missao_Benjamin = "concluida"
		break
}
}