
#region CONFIGURAÇÃO

// Salva as configurações originais da estante uma única vez
if (!config_salva) {

    idd_normal = idd;
    idd_max_normal = idd_max;

    escolha_normal = escolha;

    idd_escolha1_normal = idd_escolha1;
    idd_escolha2_normal = idd_escolha2;
    idd_dialogo_escolha_normal = idd_dialogo_escolha;

    config_salva = true;
}

#endregion


#region CONFIGURAÇÃO DO DIA

if (global.day == 6) {

    idd = 171;
    idd_max = 182;

    escolha = false;

    idd_escolha1 = 0;
    idd_escolha2 = 0;
    idd_dialogo_escolha = 0;

}
else {

    idd = idd_normal;
    idd_max = idd_max_normal;

    escolha = escolha_normal;

    idd_escolha1 = idd_escolha1_normal;
    idd_escolha2 = idd_escolha2_normal;
    idd_dialogo_escolha = idd_dialogo_escolha_normal;

}

#endregion


#region INTERAÇÃO

var _pode_interagir = (
    !global.inte
    && !global.stun
    && place_meeting(x, y, obj_player)
    && keyboard_check_pressed(ord("X"))
);

// Usa a função original de interação
dialogue_text(
    idd,
    idd_max,
    escolha,
    idd_escolha1,
    idd_escolha2,
    idd_dialogo_escolha
);

// Marca que o jornal começou
if (global.day == 6 && _pode_interagir && global.inte) {

    global.escolha = false;

    jornal_assistindo = true;

    show_debug_message("Jornal de sábado iniciado!");

}

#endregion


#region FINALIZAÇÃO DO JORNAL

if (jornal_assistindo && !global.inte) {

    global.jornal_sab = true;

    jornal_assistindo = false;

    show_debug_message("Jornal de sábado concluído!");

}

#endregion


#region ENTREGA DO ITEM

if (
    global.day != 6
    && global.escolheu
    && global.id_dialogo_escolha == idd_dialogo_escolha
) {

    var _player = instance_find(obj_player, 0);

    if (_player != noone) {

        var _has_item = false;

        for (var _i = 0; _i < array_length(_player.inventario); _i++) {

            if (_player.inventario[_i] == iten) {
                _has_item = true;
                break;
            }

        }

        if (!_has_item) {
            array_push(_player.inventario, iten);
        }

    }

}

#endregion
