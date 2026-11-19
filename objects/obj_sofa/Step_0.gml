dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2,idd_dialogo_escolha);

if (global.id_dialogo_escolha == idd_dialogo_escolha && global.escolheu){
	if (global.day >= 7){
		global.day = 1;
		global.actionday = 0;
	}else{
		global.day += 1;
		global.actionday = 0;
	}
	fadein_fadeout();
}	