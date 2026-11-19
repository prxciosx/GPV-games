var _fala = scr_guarda_dialogo();

idd = _fala.id;
idd_max = _fala.id_max;

escolha = false;
idd_dialogo_escolha = 0;
idd_escolha1 = 0;
idd_escolha2 = 0;

dialogue_text(idd, idd_max, escolha, idd_escolha1, idd_escolha2, idd_dialogo_escolha);

#region VERIFICAR MISSÃO DA LYKA

var _tem_cigarro = false;
var _player = instance_find(obj_player, 0);

if (_player != noone) {
    for (var i = 0; i < array_length(_player.inventario); i++) {
        if (_player.inventario[i] == "Cigarro") {
            _tem_cigarro = true;
            break;
        }
    }
}

var _distraido = false;

if (variable_global_exists("Gato_lyka")) {
    _distraido = global.Gato_lyka == "Concertado" && !_tem_cigarro;
}

#endregion


#region MOVIMENTAÇÃO

// Durante a distração, fica parado
if (_distraido) {
    guarda_andando = false;
    guarda_alvo_x = x;
    guarda_tempo = random_range(4, 8);

    if (sprite_index != spr_guarda_idle) {
        sprite_index = spr_guarda_idle;
        image_index = 0;
    }

    image_speed = 0;
    exit;
}


// Se estiver andando
if (guarda_andando) {

    var _distancia = abs(guarda_alvo_x - x);
    var _passo = guarda_velocidade * (delta_time / 1000000);

    if (_distancia <= _passo) {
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

    if (sprite_index != spr_guarda_walk) {
        sprite_index = spr_guarda_walk;
        image_index = 0;
    }

    image_speed = 1;
}

// Se estiver parado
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

        // Se estiver encostado em um limite, tenta andar para o outro lado
        if (abs(guarda_alvo_x - x) < 10) {
            guarda_alvo_x = clamp(
                x - (_direcao * _distancia),
                32,
                4000
            );
        }

        guarda_andando = true;
    }

    if (sprite_index != spr_guarda_idle) {
        sprite_index = spr_guarda_idle;
        image_index = 0;
    }

    image_speed = 0;
}

#endregion