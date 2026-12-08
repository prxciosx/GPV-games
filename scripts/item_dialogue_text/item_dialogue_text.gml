
function item_dialogue_text(_nome, _idd, _idd_max, _escolha, _idd_escolha1, _idd_escolha2, _idd_dialogo_escolha) {

    var _player = instance_find(obj_player, 0);

    show_debug_message("PASSO 1 - Entrou na função");

    if (_player == noone) {
        show_debug_message("ERRO: PLAYER NAO ENCONTRADO");
        return;
    }

    show_debug_message("PASSO 2 - Player encontrado");
    show_debug_message("Inventario aberto: " + string(global.inv_aberto));
    show_debug_message("Dialogo ativo: " + string(global.inte));
    show_debug_message("Indice selecionado: " + string(inv_selecionado));

    if (!global.inv_aberto || global.inte) {
        show_debug_message("BLOQUEADO: inventario fechado ou dialogo ativo");
        return;
    }

    if (inv_selecionado < 0 || inv_selecionado >= array_length(_player.inventario)) {
        show_debug_message("BLOQUEADO: indice invalido");
        return;
    }

    var _item = _player.inventario[inv_selecionado];

    show_debug_message("Item selecionado: [" + _item + "]");
    show_debug_message("Item esperado: [" + _nome + "]");

    if (_item != _nome) {
        show_debug_message("BLOQUEADO: nome diferente");
        return;
    }

    show_debug_message("ITEM RECONHECIDO!");

    // Continue aqui com o restante da função original.


    if (keyboard_check_pressed(ord("X")) && !global.stun) {

        show_debug_message("INTERAÇÃO COM ITEM INICIADA!");

        if (_nome == "Celular Danificado") {

            if (global.jornal_sab) {
                _idd = 182;
                _idd_max = 203;
            }
            else {
                _idd = 203;
                _idd_max = 209;
            }

            _escolha = false;
        }

        global.inte = true;
        global.id = _idd;
        global.id_max = _idd_max;
        global.escolha = _escolha;

        global.dialogo_id_anterior = -1;
        global.dialogo_letras = 0;
        global.dialogo_timer = 0;

        global.inv_dialogo = true;

        if (_escolha) {
            global.id_escolha1 = _idd_escolha1;
            global.id_escolha2 = _idd_escolha2;
            global.id_dialogo_escolha = _idd_dialogo_escolha;
        }
        else {
            global.id_dialogo_escolha = -1;
        }

    }
}
