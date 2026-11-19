dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2,idd_dialogo_escolha);


if (global.id_dialogo_escolha == idd_dialogo_escolha && global.escolheu){
	global.haskey1 = true;
	array_push(obj_player.inventario, iten);
}