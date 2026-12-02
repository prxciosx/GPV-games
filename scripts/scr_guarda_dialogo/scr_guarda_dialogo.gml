
function scr_guarda_dialogo() {

    #region VERIFICAR INVENTARIO

    var _tem_cigarro = false;
    var _player = instance_find(obj_player, 0);

    if (_player != noone) {
        for (var i = 0; i < array_length(_player.inventario); i++) {
            if (_player.inventario[i] == "Carteira de Cigarro") {
                _tem_cigarro = true;
                break;
            }
        }
    }

    #endregion


    #region DIALOGO ESPECIAL

    if (global.Gato_lyka == "Concertado" && !_tem_cigarro) {
        return {
            id: 96,
            id_max: 103
        };
    }

    #endregion


    #region FALAS NORMAIS

    if (!variable_global_exists("guarda_dia_fala")) {
        global.guarda_dia_fala = -1;
    }

    if (!variable_global_exists("guarda_fala_id")) {
        global.guarda_fala_id = 89;
    }

    // Sorteia uma fala quando muda o dia
    if (global.guarda_dia_fala != global.day) {
        global.guarda_dia_fala = global.day;
        global.guarda_fala_id = irandom_range(89, 95);
    }

    return {
        id: global.guarda_fala_id,
        id_max: global.guarda_fala_id + 1
    };

    #endregion
}
