
#region INICIALIZAÇÃO

if (!variable_instance_exists(id, "inv_menu_acao")) {
    inv_menu_acao = "";
}

if (!variable_instance_exists(id, "inv_item_arrastado")) {
    inv_item_arrastado = "";
}

if (!variable_instance_exists(id, "inv_arrastando")) {
    inv_arrastando = -1;
}

#endregion


#region ABRIR E FECHAR INVENTÁRIO

if (keyboard_check_pressed(ord("M")) && !global.inte) {

    global.inv_aberto = !global.inv_aberto;

    inv_menu = false;
    inv_menu_acao = "";

    inv_arrastando = -1;
    inv_item_arrastado = "";

}

#endregion


#region CONTROLE DO INVENTÁRIO

var _player = instance_find(obj_player, 0);

if (_player != noone) {

    var _total = array_length(_player.inventario);


    
	
#region GERENCIAR ITENS FORA DOS SLOTS VISÍVEIS

// OS SLOTS 0 ATÉ 8 SÃO VISÍVEIS.
// QUALQUER ÍNDICE A PARTIR DO 9 É RESERVA.

var _total = array_length(_player.inventario);

// PERCORRER TODOS OS ÍNDICES DE RESERVA

if (_total > 9) {

    for (var i = 9; i < _total; i++) {

        var _item_reserva = _player.inventario[i];

        // IGNORAR POSIÇÕES VAZIAS

        if (
            !is_undefined(_item_reserva)
            && _item_reserva != ""
            && _item_reserva != " "
        ) {

            // PROCURAR UM SLOT VAZIO ENTRE OS 9 VISÍVEIS

            var _slot_livre = -1;

            for (var j = 0; j < 9; j++) {

                if (j < _total) {

                    var _item_atual = _player.inventario[j];

                    if (
                        is_undefined(_item_atual)
                        || _item_atual == ""
                        || _item_atual == " "
                    ) {

                        _slot_livre = j;
                        break;

                    }

                }

            }

            // TRANSFERIR O ITEM

            if (_slot_livre != -1) {

                _player.inventario[_slot_livre] = _item_reserva;
                _player.inventario[i] = " ";

                show_debug_message(
                    "Item do índice " + string(i)
                    + " transferido para o slot "
                    + string(_slot_livre + 1)
                );

            }

        }

    }

}

#endregion




    // O RESTANTE DO CONTROLE SÓ FUNCIONA COM O INVENTÁRIO ABERTO

    if (global.inv_aberto && !global.inte) {

        var _mx = device_mouse_x_to_gui(0);
        var _my = device_mouse_y_to_gui(0);

        // ATUALIZAR O TAMANHO DO ARRAY

        _total = array_length(_player.inventario);


        #region IDENTIFICAR SLOT DO MOUSE

        var _col = floor((_mx - inv_inicio_x) / (inv_slot + inv_espaco));
        var _row = floor((_my - inv_inicio_y) / (inv_slot + inv_espaco));

        var _slot = -1;

        if (_col >= 0 && _col < 3 && _row >= 0 && _row < 3) {

            var _local_x = _mx - (inv_inicio_x + _col * (inv_slot + inv_espaco));
            var _local_y = _my - (inv_inicio_y + _row * (inv_slot + inv_espaco));

            if (
                _local_x >= 0 && _local_x < inv_slot
                && _local_y >= 0 && _local_y < inv_slot
            ) {

                _slot = _row * 3 + _col;

            }

        }

        #endregion


        #region ABRIR MENU COM BOTÃO DIREITO

        if (mouse_check_button_pressed(mb_right)) {

            inv_menu = false;
            inv_menu_acao = "";

            if (_slot >= 0 && _slot < 9 && _slot < _total) {

                var _nome = _player.inventario[_slot];

                if (
                    !is_undefined(_nome)
                    && _nome != ""
                    && _nome != " "
                ) {

                    inv_menu = true;
                    inv_menu_acao = "interagir";

                    inv_menu_indice = _slot;

                    inv_menu_x = _mx;
                    inv_menu_y = _my;

                }

            }

        }

        #endregion


        #region CLIQUE ESQUERDO

        if (mouse_check_button_pressed(mb_left)) {

            if (inv_menu) {


                #region OPÇÃO INTERAGIR

                if (inv_menu_acao == "interagir") {

                    if (
                        _mx >= inv_menu_x
                        && _mx <= inv_menu_x + 190
                        && _my >= inv_menu_y
                        && _my <= inv_menu_y + 60
                    ) {

                        if (
                            inv_menu_indice >= 0
                            && inv_menu_indice < array_length(_player.inventario)
                        ) {

                            var _nome = _player.inventario[inv_menu_indice];


                            #region COSTURAR GATO

                            if (_nome == "Senhor Meia Noite - Rasgado") {

                                var _olho = false;
                                var _fio = false;
                                var _agulha = false;

                                for (var i = 0; i < array_length(_player.inventario); i++) {

                                    var _item = _player.inventario[i];

                                    if (_item == "Olho Verde") {
                                        _olho = true;
                                    }

                                    if (_item == "Fios Soltos") {
                                        _fio = true;
                                    }

                                    if (_item == "Agulha de Costura") {
                                        _agulha = true;
                                    }

                                }

                                if (_olho && _fio && _agulha) {

                                    inv_menu_acao = "costurar_gato";

                                }
                                else {

                                    show_debug_message("Faltam materiais para costurar!");

                                    inv_menu = false;
                                    inv_menu_acao = "";

                                }

                            }

                            #endregion


                            #region CELULAR DANIFICADO

                            else if (_nome == "Celular Danificado") {

                                if (global.jornal_sab) {

                                    global.id = 182;
                                    global.id_max = 203;
									
									global.final_bom = true;

                                }
                                else {

                                    global.id = 203;
                                    global.id_max = 209;

                                }

                                global.inte = true;
                                global.inv_dialogo = true;

                                global.escolha = false;
                                global.escolheu = false;
                                global.id_dialogo_escolha = -1;

                                global.dialogo_id_anterior = -1;
                                global.dialogo_letras = 0;
                                global.dialogo_timer = 0;

                                global.inv_aberto = false;

                                inv_menu = false;
                                inv_menu_acao = "";

                                inv_arrastando = -1;
                                inv_item_arrastado = "";

                                show_debug_message("Ligação iniciada!");

                            }

                            #endregion


                            #region OUTROS ITENS

                            else {

                                inventory_interact(_nome, _player);

                                inv_menu = false;
                                inv_menu_acao = "";

                            }

                            #endregion

                        }
                        else {

                            inv_menu = false;
                            inv_menu_acao = "";

                        }

                    }
                    else {

                        inv_menu = false;
                        inv_menu_acao = "";

                    }

                }

                #endregion


                #region CONFIRMAR COSTURA

                else if (inv_menu_acao == "costurar_gato") {

                    // BOTÃO COSTURAR

                    if (
                        _mx >= inv_menu_x + 35
                        && _mx <= inv_menu_x + 165
                        && _my >= inv_menu_y + 85
                        && _my <= inv_menu_y + 145
                    ) {

                        var _pos_olho = -1;
                        var _pos_fio = -1;
                        var _pos_agulha = -1;

                        var _pos_gato = inv_menu_indice;

                        for (var i = 0; i < array_length(_player.inventario); i++) {

                            var _item = _player.inventario[i];

                            if (_item == "Olho Verde" && _pos_olho == -1) {
                                _pos_olho = i;
                            }

                            if (_item == "Fios Soltos" && _pos_fio == -1) {
                                _pos_fio = i;
                            }

                            if (_item == "Agulha de Costura" && _pos_agulha == -1) {
                                _pos_agulha = i;
                            }

                        }

                        var _gato_valido = (
                            _pos_gato >= 0
                            && _pos_gato < array_length(_player.inventario)
                            && _player.inventario[_pos_gato] == "Senhor Meia Noite - Rasgado"
                        );

                        if (
                            _pos_olho >= 0
                            && _pos_fio >= 0
                            && _pos_agulha >= 0
                            && _gato_valido
                        ) {

                            _player.inventario[_pos_olho] = " ";
                            _player.inventario[_pos_fio] = " ";
                            _player.inventario[_pos_agulha] = " ";

                            _player.inventario[_pos_gato] = "Senhor Meia Noite - Consertado";

                            show_debug_message("Costura realizada com sucesso!");

                        }
                        else {

                            show_debug_message("Não foi possível costurar: itens ausentes.");

                        }

                        inv_menu = false;
                        inv_menu_acao = "";

                    }

                    // BOTÃO CANCELAR

                    else if (
                        _mx >= inv_menu_x + 215
                        && _mx <= inv_menu_x + 365
                        && _my >= inv_menu_y + 85
                        && _my <= inv_menu_y + 145
                    ) {

                        inv_menu = false;
                        inv_menu_acao = "";

                    }

                    else {

                        inv_menu = false;
                        inv_menu_acao = "";

                    }

                }

                #endregion

            }


            #region COMEÇAR A ARRASTAR

            else if (_slot >= 0 && _slot < 9 && _slot < _total) {

                var _nome = _player.inventario[_slot];

                if (
                    !is_undefined(_nome)
                    && _nome != ""
                    && _nome != " "
                ) {

                    inv_arrastando = _slot;
                    inv_item_arrastado = _nome;

                    inv_selecionado = _slot;

                }

            }

            #endregion

        }

        #endregion



		
		
#region SOLTAR ITEM

if (mouse_check_button_released(mb_left)) {

    if (inv_arrastando >= 0) {

        var _origem = inv_arrastando;
        var _destino = _slot;

        var _tamanho_atual = array_length(_player.inventario);

        if (
            _origem >= 0
            && _origem < _tamanho_atual
            && _player.inventario[_origem] == inv_item_arrastado
        ) {

            if (
                _destino >= 0
                && _destino < 9
                && _destino != _origem
            ) {

                // SÓ MOVIMENTAR SE O DESTINO EXISTIR

                if (_destino < _tamanho_atual) {

                    var _item_destino = _player.inventario[_destino];

                    // DESTINO VAZIO

                    if (
                        is_undefined(_item_destino)
                        || _item_destino == ""
                        || _item_destino == " "
                    ) {

                        _player.inventario[_destino] = inv_item_arrastado;
                        _player.inventario[_origem] = " ";

                    }

                    // TROCAR ITENS

                    else {

                        _player.inventario[_destino] = inv_item_arrastado;
                        _player.inventario[_origem] = _item_destino;

                    }

                }

            }

        }

        inv_arrastando = -1;
        inv_item_arrastado = "";

    }

}

#endregion


#endregion


#endregion


    }

}


#endregion
