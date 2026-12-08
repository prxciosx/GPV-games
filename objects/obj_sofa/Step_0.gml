
var _player = instance_find(obj_player, 0);

if (global.id_dialogo_escolha == idd_dialogo_escolha && global.escolheu) {

    if ((global.Diamlyka == global.day) && !global._tem_cigarro) {
        exit;
    }

    if (global.day >= 7) {
        global.day = 1;
        global.daycount++;
    }
    else {
        global.day += 1;
    }

    // FINAL VERDADEIRO
    if (global.final_bom) {

        global.final_bom_transicao = true;
        global.final_bom_dialogo = false;

        fadein_fadeout(Final_Bom);

        exit;
    }

    // MUDANÇA NORMAL DE DIA
    fadein_fadeout();

}

dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2, idd_dialogo_escolha);
