var _player = instance_find(obj_player, 0);
var _concertou = false;;
if ((global.day == 3) or (global.day >= 5 and global.day < 7)) {

    #region DIALOGO

    if (talk) {

        switch (global.Gato_lyka) {

            // PRIMEIRA CONVERSA: entrega do brinquedo rasgado
            case "rasgado":
                dialogue_text(
                    idd,
                    idd_max,
                    escolha,
                    idd_escolha1,
                    idd_escolha2,
                    idd_dialogo_escolha
                );

                if (global.id_dialogo_escolha == idd_dialogo_escolha && global.escolheu) {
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
                    global.Gato_lyka = "";
                }

            break;


            // AGUARDANDO O ITEM PARA CONSERTAR
            case "":
                if (!missao) {

                    for (var i = 0; i < array_length(obj_player.inventario); i++) {

                        if (obj_player.inventario[i] == itens_missao) {

                            array_delete(obj_player.inventario, i, 1);

                            global.Gato_lyka = "Concertado";

                            break;
                        }
                    }
                }

                if (missao) {
                    idd = 45;
                    idd_max = 51;
                }
                else {
                    idd = 52;
                    idd_max = 55;
                }

				escolha = false;
                idd_dialogo_escolha = 0;
                idd_escolha1 = 0;
                idd_escolha2 = 0;

                dialogue_text(
                    idd,
                    idd_max,
                    escolha,
                    idd_escolha1,
                    idd_escolha2,
                    idd_dialogo_escolha
                );
                

            break;


            // BRINQUEDO CONSERTADO: PRÓXIMA CONVERSA
            case "Concertado":
				if (!global.salvou_dia){
					global.Diamlyka = global.day;
					global.salvou_dia = true;
				}

                idd = 45;
                idd_max = 51;

                escolha = false;
                idd_dialogo_escolha = 0;
                idd_escolha1 = 0;
                idd_escolha2 = 0;

				if (!missao){
	                dialogue_text(
	                    idd,
	                    idd_max,
	                    escolha,
	                    idd_escolha1,
						idd_escolha2,
						idd_dialogo_escolha
					);
				}
				_concertou = true;
                // Conclui depois que o diálogo terminar
                if (global.inte && global.id_max == idd_max && global.id >= idd_max-1 && _concertou) {
                    for (var _i = 0; _i < array_length(_player.inventario); _i++) {

				        if (_player.inventario[_i] == itens_missao) {
				           _player.inventario[_i] = "";
				        }
				    }
					missao = true;
					global.Missao_Lyka = "concluida";
                }

            break;
        }
    }

    #endregion
}
