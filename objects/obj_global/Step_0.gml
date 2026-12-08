#region CAMERA

var _cam = view_get_camera(0);
var _p = instance_find(obj_player, 0);

if (_cam != -1 && _p != noone) {

    var _camw = camera_get_view_width(_cam);
    var _camh = camera_get_view_height(_cam);

    var _camx = _p.x - (_camw / 2);
    var _camy = _p.y - (_camh / 2);

    _camx = clamp(_camx, 0, max(0, room_width - _camw));
    _camy = clamp(_camy, 0, max(0, room_height - _camh));

    camera_set_view_pos(_cam, _camx, _camy);

}

#endregion


#region DIALOGOS

if (global.inte && (caixa || global.inv_dialogo)) {

    if (array_length(global.dialogos) <= 0
    || global.id < 0
    || global.id >= array_length(global.dialogos)) {

        global.inte = false;
        caixa = false;
        global.stun = false;

        exit;

    }

    // Reinicia o texto quando o ID mudar
    if (global.id != global.dialogo_id_anterior) {

        global.dialogo_id_anterior = global.id;
        global.dialogo_letras = 0;
        global.dialogo_timer = 0;
        global.escolheu = false;

    }

    var _texto = global.dialogos[global.id].texto;
    var _total = 0;

    for (var i = 1; i <= string_length(_texto); i++) {

        if (string_char_at(_texto, i) != "*") {
            _total++;
        }

    }

    global.dialogo_letras = clamp(global.dialogo_letras, 0, _total);

    // Digitação automática
    if (global.dialogo_letras < _total) {

        global.dialogo_timer += delta_time / 1000000;

        if (global.dialogo_timer >= 0.03) {

            global.dialogo_timer -= 0.03;
            global.dialogo_letras = min(global.dialogo_letras + 1, _total);

        }

    }

    var _completo = global.dialogo_letras >= _total;

    // Verifica se este diálogo é o de escolha
    var _dialogo_correto = (
        global.escolha
        && global.id == global.id_dialogo_escolha
    );

    global.stun = true;

    if (keyboard_check_pressed(ord("X"))) {

        if (!_completo) {

            global.dialogo_letras = _total;
            global.dialogo_timer = 0;

        }
        else if (!_dialogo_correto) {

            if (global.id + 1 < global.id_max) {

                global.id++;

            }
            else {

                global.inte = false;

            }

        }

    }

    // Escolhas
    if (_dialogo_correto && _completo) {

        if (keyboard_check_pressed(ord("Y"))) {

            global.id = global.id_escolha1;
            global.escolheu = true;
            global.escolha = false;

        }
        else if (keyboard_check_pressed(ord("N"))) {

            global.id = global.id_escolha2;
            global.escolheu = false;
            global.escolha = false;

        }

    }

}
else {

    global.inv_dialogo = false;
    caixa = false;
    global.stun = false;

}

#endregion


#region DIAS E NPCs

switch (global.day) {

    case 1: // Segunda

        day_text = "Segunda";

        instance_destroy(obj_npc_lyka);
        instance_destroy(obj_npc_benjamin);

    break;


    case 2: // Terça

        day_text = "Terça";

        instance_destroy(obj_npc_lyka);
        instance_destroy(obj_npc_benjamin);

        if (room == Sala) {

            if (!instance_exists(obj_npc_celina)) {

                instance_create_depth(
                    3232,
                    1056,
                    0,
                    obj_npc_celina
                );

            }

        }

    break;


    case 3: // Quarta

        day_text = "Quarta";

        instance_destroy(obj_npc_benjamin);

        if (room == Sala) {

            if (!instance_exists(obj_npc_celina)) {

                instance_create_depth(
                    3232,
                    1056,
                    0,
                    obj_npc_celina
                );

            }

            if (!instance_exists(obj_npc_lyka)) {

                instance_create_depth(
                    1696,
                    1056,
                    0,
                    obj_npc_lyka
                );

            }
            else {

                var lyka = instance_find(obj_npc_lyka, 0);
                var guarda = instance_find(obj_npc_guarda, 0);

                if (global.Gato_lyka == "Concertado"
                && ((global.inte && global.id >= global.id_max - 1) || lyka_fim)) {

                    if (!fade_lyka) {

                        fadein_fadeout();
                        fade_lyka = true;

                    }

                    lyka_fim = true;

                    if (global.day == global.Diamlyka && guarda != noone) {

                        guarda.x = 3392;
                        guarda.y = 1216;

                    }

                    lyka.x = 3168;
                    lyka.y = 1184;

                }
                else {

                    lyka.x = 1696;
                    lyka.y = 1056;

                }

            }

        }

    break;


    case 4: // Quinta

        day_text = "Quinta";

        instance_destroy(obj_npc_lyka);

        if (room == Porao && global.abriuporao) {

            var benjamin = instance_find(obj_npc_benjamin, 0);

            if (benjamin == noone) {

                instance_create_depth(
                    160,
                    1280,
                    0,
                    obj_npc_benjamin
                );

            }
            else {

                benjamin.x = 160;
                benjamin.y = 1280;

            }

        }

    break;


    case 5: // Sexta

        day_text = "Sexta";

        instance_destroy(obj_npc_benjamin);

        if (room == Sala) {

            if (!instance_exists(obj_npc_lyka)) {

                instance_create_depth(
                    2112,
                    1248,
                    0,
                    obj_npc_lyka
                );

            }
            else {

                var lyka = instance_find(obj_npc_lyka, 0);
                var guarda = instance_find(obj_npc_guarda, 0);

                if (global.Gato_lyka == "Concertado") {

                    if (!fade_lyka) {

                        fadein_fadeout();
                        fade_lyka = true;

                    }

                    lyka_fim = true;

                    if (global.day == global.Diamlyka && guarda != noone) {

                        guarda.x = 3392;
                        guarda.y = 1216;

                    }

                    lyka.x = 3168;
                    lyka.y = 1184;

                }
                else {

                    lyka.x = 2112;
                    lyka.y = 1248;

                }

            }

        }

    break;


    case 6: // Sábado

        day_text = "Sábado";

        if (room != Sala) {

            instance_destroy(obj_npc_benjamin);

        }

        if (room == Sala && !instance_exists(obj_npc_benjamin)) {

            var benjamin = instance_create_depth(
                992,
                1024,
                0,
                obj_npc_benjamin
            );

            benjamin.image_xscale = -1;

        }

        // A TV_ESTANTE permanece na sala.

        if (room == Sala && global.abriuporao) {

            if (!instance_exists(obj_npc_lyka)) {

                instance_create_depth(
                    3776,
                    1088,
                    0,
                    obj_npc_lyka
                );

            }
            else {

                var lyka = instance_find(obj_npc_lyka, 0);
                var guarda = instance_find(obj_npc_guarda, 0);

                if (global.Gato_lyka == "Concertado") {

                    if (!fade_lyka) {

                        fadein_fadeout();
                        fade_lyka = true;

                    }

                    lyka_fim = true;

                    if (global.day == global.Diamlyka && guarda != noone) {

                        guarda.x = 3392;
                        guarda.y = 1216;

                    }

                    lyka.x = 3168;
                    lyka.y = 1184;

                }
                else {

                    lyka.x = 3776;
                    lyka.y = 1088;

                }

            }

        }

    break;


    case 7: // Domingo

        day_text = "Domingo";

        instance_destroy(obj_npc_lyka);

        if (room == Porao) {

            if (!instance_exists(obj_npc_benjamin)) {

                instance_create_depth(
                    160,
                    1280,
                    0,
                    obj_npc_benjamin
                );

            }
            else {

                var benjamin = instance_find(obj_npc_benjamin, 0);

                benjamin.x = 160;
                benjamin.y = 1280;

            }

        }

    break;

}

#endregion


#region INICIALIZAÇÃO DOS FINAIS

if (!variable_global_exists("fracasso_transicao_iniciada")) {
    global.fracasso_transicao_iniciada = false;
}

if (!variable_global_exists("fracasso_iniciado")) {
    global.fracasso_iniciado = false;
}

if (!variable_global_exists("final_bom")) {
    global.final_bom = false;
}

if (!variable_global_exists("final_bom_dia_definido")) {
    global.final_bom_dia_definido = false;
}

if (!variable_global_exists("final_bom_dia")) {
    global.final_bom_dia = 0;
}

if (!variable_global_exists("final_bom_transicao")) {
    global.final_bom_transicao = false;
}

if (!variable_global_exists("final_bom_dialogo")) {
    global.final_bom_dialogo = false;
}

#endregion


#region INICIAR FRACASSO

// O fracasso só acontece se o final verdadeiro NÃO estiver liberado.
if (global.daycount >= 15 && !global.final_bom) {

    global.stun = true;

    // PRIMEIRA ETAPA: preparar a transição
    if (!global.fracasso_transicao_iniciada) {

        with (all) {
            image_alpha = 0;
        }

        global.fracasso_transicao_iniciada = true;

        fadein_fadeout(Fracasso_1);

    }

    // SEGUNDA ETAPA: iniciar o diálogo
    if (room == Fracasso_1 && !global.fracasso_iniciado) {

        global.inte = true;

        global.id = 169;
        global.id_max = 171;
        global.escolha = false;

        global.dialogo_id_anterior = -1;
        global.dialogo_letras = 0;
        global.dialogo_timer = 0;

        global.inv_dialogo = false;

        caixa = true;

        global.fracasso_iniciado = true;

    }

    // TERCEIRA ETAPA: reiniciar depois do diálogo
    if (room == Fracasso_1
    && global.fracasso_iniciado
    && !global.inte) {

        game_restart();

    }

}

#endregion


#region FINAL VERDADEIRO

// Registra o dia em que o final foi liberado.
if (global.final_bom) {

    if (!global.final_bom_dia_definido) {

        global.final_bom_dia = global.daycount;
        global.final_bom_dia_definido = true;

    }

    // Só inicia a transição depois que o jogador dormir
    // e o daycount avançar.
    if (global.daycount > global.final_bom_dia
    && !global.final_bom_transicao) {

        global.final_bom_transicao = true;
        global.stun = true;

        global.inte = false;
        global.inv_dialogo = false;
        global.final_bom_dialogo = false;

        fadein_fadeout(Final_Bom);

    }

}


// INICIAR DIÁLOGO NA SALA DO FINAL
if (room == Final_Bom) {

    global.stun = true;

    if (!global.final_bom_dialogo) {

        global.inte = true;

        global.id = 209;
        global.id_max = 219;
        global.escolha = false;

        global.dialogo_id_anterior = -1;
        global.dialogo_letras = 0;
        global.dialogo_timer = 0;

        global.inv_dialogo = false;

        caixa = true;

        global.final_bom_dialogo = true;

    }

    // O último diálogo é o ID 218.
    // id_max é exclusivo, então não pode comparar com 219.
    if (global.final_bom_dialogo
    && global.id >= global.id_max - 1
    && !global.inte) {

        game_restart();

    }

}

#endregion