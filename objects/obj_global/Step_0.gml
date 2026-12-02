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

if (global.inte && caixa) {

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

    // Comparação direta: não procura outros diálogos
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

    // Só aceita escolhas no ID configurado e com o texto completo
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
    caixa = false;
    global.stun = false;
}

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
		if (room == Sala){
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
                instance_create_depth(1696, 1056, 0, obj_npc_lyka);
            } else {
                var lyka = instance_find(obj_npc_lyka, 0);
				var guarda = instance_find(obj_npc_guarda, 0);
                if (global.Gato_lyka == "Concertado" && ((global.inte && global.id >= global.id_max-1) or (lyka_fim))){
					if (!fade_lyka){
						fadein_fadeout();
						fade_lyka = true;
					}
					lyka_fim = true
					if (global.day == global.Diamlyka){
						guarda.x = 3392;
						guarda.y = 1216;
					}
					lyka.x = 3168;
					lyka.y = 1184;
				} else{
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
            var novo_benjamin = instance_create_depth(
                160, 1280, 0, obj_npc_benjamin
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
                instance_create_depth(2112, 1248, 0, obj_npc_lyka);
            } else {
                var lyka = instance_find(obj_npc_lyka, 0);
				var guarda = instance_find(obj_npc_guarda, 0);
				if (global.Gato_lyka == "Concertado"){
					if (!fade_lyka){
						fadein_fadeout();
						fade_lyka = true;
					}
					lyka_fim = true
					if (global.day == global.Diamlyka){
						guarda.x = 3392;
						guarda.y = 1216;
					}
					lyka.x = 3168;
					lyka.y = 1184;
				} else{
					lyka.x = 2112;
					lyka.y = 1248;
				}
            }
        }
    break;

    case 6: // Sábado
        day_text = "Sábado";
        instance_destroy(obj_npc_benjamin);

        if (room == Sala && global.abriuporao) {
            if (!instance_exists(obj_npc_lyka)) {
                instance_create_depth(3776, 1088, 0, obj_npc_lyka);
            } else {
                var lyka = instance_find(obj_npc_lyka, 0);
				var guarda = instance_find(obj_npc_guarda, 0);
                if (global.Gato_lyka == "Concertado"){
					if (!fade_lyka){
						fadein_fadeout();
						fade_lyka = true;
					}
					lyka_fim = true
					if (global.day == global.Diamlyka){
						guarda.x = 3392;
						guarda.y = 1216;
					}
					lyka.x = 3168;
					lyka.y = 1184;
				} else{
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
                instance_create_depth(160, 1280, 0, obj_npc_benjamin);
            } else {
                var benjamin = instance_find(obj_npc_benjamin, 0);
                benjamin.x = 160;
                benjamin.y = 1280;
            }
        }
    break;
}