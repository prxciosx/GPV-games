#region DIALOGO

var _player = instance_find(obj_player, 0);
var _tem_cigarro = false;
var has_iten = false;

// Verifica o inventário
if (_player != noone) {

    for (var i = 0; i < array_length(_player.inventario); i++) {

        if (_player.inventario[i] == "Carteira de Cigarro") {
            _tem_cigarro = true;
            break;
        }

    }

}

// Atualiza variável global
global._tem_cigarro = _tem_cigarro;


// Verifica se a missão da Lyka foi concluída neste mesmo dia
var _missao_lyka_hoje = (
    global.Gato_lyka == "Concertado"
    && variable_global_exists("Diamlyka")
    && global.Diamlyka == global.day
);

// Verifica se o guarda está distraído
var _distraido = (
    _missao_lyka_hoje
    && !_tem_cigarro
);


// Define o diálogo
if (_distraido) {

    idd = 96;
    idd_max = 105;

    escolha = true;
    idd_dialogo_escolha = 102;
    idd_escolha1 = 103;
    idd_escolha2 = 104;

}
else {

    // Sorteia uma fala normal por dia
    if (!variable_global_exists("guarda_dia_fala")) {
        global.guarda_dia_fala = -1;
    }

    if (global.guarda_dia_fala != global.day) {

        global.guarda_dia_fala = global.day;
        global.guarda_fala_id = irandom_range(89, 95);

    }

    idd = global.guarda_fala_id;
    idd_max = idd + 1;

    escolha = false;
    idd_dialogo_escolha = 0;
    idd_escolha1 = 0;
    idd_escolha2 = 0;

}


// Executa o diálogo
dialogue_text(
    idd,
    idd_max,
    escolha,
    idd_escolha1,
    idd_escolha2,
    idd_dialogo_escolha
);


// Se escolheu roubar, recebe a carteira
if (
    global.inte
    && global.id == 103
    && _player != noone
    && !_tem_cigarro
) {

    for (var _i = 0; _i < array_length(_player.inventario); _i++) {

        if (_player.inventario[_i] == iten) {
            has_iten = true;
            break;
        }

    }

    if (!has_iten) {
        array_push(_player.inventario, iten);
    }

    _tem_cigarro = true;
    global._tem_cigarro = true;

}


// Atualiza o estado da distração
_distraido = (
    _missao_lyka_hoje
    && !_tem_cigarro
);

#endregion


#region MOVIMENTAÇÃO

// Guarda parado somente enquanto estiver distraído
if (_distraido) {

    guarda_andando = false;
    guarda_alvo_x = x;
    guarda_tempo = 5;

    sprite_index = spr_guarda_idle;
    image_speed = 0;

}
else {

    // Andando
    if (guarda_andando) {

        var _passo = guarda_velocidade * (delta_time / 1000000);

        if (abs(guarda_alvo_x - x) <= _passo) {

            x = guarda_alvo_x;
            guarda_andando = false;
            guarda_tempo = random_range(4, 8);

        }
        else {

            if (guarda_alvo_x > x) {
                x += _passo;
                image_xscale = 1;
            }
            else {
                x -= _passo;
                image_xscale = -1;
            }

        }

        sprite_index = spr_guarda_walk;
        image_speed = 1;

    }

    // Parado
    else {

        guarda_tempo -= delta_time / 1000000;

        if (guarda_tempo <= 0) {

            var _direcao = choose(-1, 1);
            var _distancia = random_range(180, 320);

            guarda_alvo_x = clamp(
                x + (_direcao * _distancia),
                32,
                4000
            );

            if (abs(guarda_alvo_x - x) < 10) {

                guarda_alvo_x = clamp(
                    x - (_direcao * _distancia),
                    32,
                    4000
                );

            }

            guarda_andando = true;

        }

        sprite_index = spr_guarda_idle;
        image_speed = 0;

    }

}

#endregion