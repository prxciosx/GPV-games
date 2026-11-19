if ((global.day == 3) or (global.day >= 5 and global.day<7)){
	
	
	dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2,idd_dialogo_escolha);

	switch (global.Gato_lyka){
		case "rasgado":
			if (global.id_dialogo_escolha == idd_dialogo_escolha && global.escolheu){
				array_push(obj_player.inventario, iten);
				global.Gato_lyka = ""
			}
		break;
		case "":
			if (!missao){			
				for (var i = 0; i < array_length(obj_player.inventario); i++) {
				    var item_atual = obj_player.inventario[i];
				    if (item_atual == itens_missao){
						array_delete(obj_player.inventario, i, 1); 
						missao = true;
						global.Gato_lyka = "Concertado";
					}
				}
			}
	
			if (missao){
				idd = 45;
				idd_max = 51;
				idd_dialogo_escolha = 0;

				escolha = false;

				idd_escolha1 = 0;
				idd_escolha2 = 0;
			
			} else{
				idd = 52;
				idd_max = 55;
				idd_dialogo_escolha = 0;

				escolha = false;

				idd_escolha1 = 0;
				idd_escolha2 = 0;
			
			}
		break;
		case "Concertado":
			sprite_index = spr_lyka_gato;
		break;
	}
}