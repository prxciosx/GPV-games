
#region INVENTÁRIO

if (global.inv_aberto) {

    // FUNDO DO INVENTÁRIO
    draw_sprite(spr_invbox, 0, 0, 0);

    var _player = instance_find(obj_player, 0);

    if (_player != noone) {

        // DESENHAR ITENS
        for (var i = 0; i < min(array_length(_player.inventario), 9); i++) {

            var _col = i mod 3;
            var _row = floor(i / 3);

            var _x = inv_inicio_x + _col * (inv_slot + inv_espaco);
            var _y = inv_inicio_y + _row * (inv_slot + inv_espaco);

            var _nome = string_trim(string(_player.inventario[i]));
			var _frame = -1;

            // PROCURAR SPRITE NA TABELA CSV
			if (_nome != "") {

			    for (var j = 0; j < array_length(inv_nomes); j++) {

			        if (string_trim(inv_nomes[j]) == _nome) {

			            _frame = inv_sprites[j];
			            break;

			        }

			    }

			}

            // DESENHAR ITEM
			if (_frame >= 0) {

			    var _largura = sprite_get_width(spr_itens);
			    var _altura = sprite_get_height(spr_itens);

			    draw_sprite(
			        spr_itens,
			        _frame,
			        _x + (inv_slot / 2) - (_largura / 2) + sprite_get_xoffset(spr_itens),
			        _y + (inv_slot / 2) - (_altura / 2) + sprite_get_yoffset(spr_itens)
			    );

			}

            // DESTAQUE DO ITEM SELECIONADO
            if (inv_selecionado == i) {

                draw_set_color(c_yellow);

                draw_rectangle(
                    _x,
                    _y,
                    _x + inv_slot,
                    _y + inv_slot,
                    true
                );

                draw_set_color(c_white);

            }

        }

    }


    // MENUS DE INTERAÇÃO
    if (inv_menu) {

        draw_set_alpha(1);
        draw_set_color(c_black);


        // MENU INICIAL
        if (inv_menu_acao == "interagir") {

            draw_rectangle(
                inv_menu_x,
                inv_menu_y,
                inv_menu_x + 190,
                inv_menu_y + 60,
                false
            );

            draw_set_color(c_white);
            draw_set_font(Font1);

            draw_text(
                inv_menu_x + 15,
                inv_menu_y + 10,
                "Interagir"
            );

        }


        // MENU DE CONFIRMAÇÃO DA COSTURA
        else if (inv_menu_acao == "costurar_gato") {

            // Caixa maior para acomodar os textos
            draw_set_color(c_black);

            draw_rectangle(
                inv_menu_x,
                inv_menu_y,
                inv_menu_x + 390,
                inv_menu_y + 170,
                false
            );

            draw_set_color(c_white);
            draw_set_font(Font1);

            draw_set_halign(fa_center);

            // TÍTULO
            draw_text(
                inv_menu_x + 195,
                inv_menu_y + 15,
                "Costurar Senhor Meia Noite?"
            );

            // OPÇÃO COSTURAR
            draw_text(
                inv_menu_x + 100,
                inv_menu_y + 100,
                "Costurar"
            );

            // OPÇÃO CANCELAR
            draw_text(
                inv_menu_x + 290,
                inv_menu_y + 100,
                "Cancelar"
            );

            draw_set_halign(fa_left);

        }

    }

    // RESTAURAR CONFIGURAÇÕES
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);

}

#endregion
