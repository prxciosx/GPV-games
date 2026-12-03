draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(Font1);
draw_set_color(c_white);

draw_text(32, 24, "Dia: "+day_text);
/// ========================================
/// DRAW GUI — CAIXA DE DIÁLOGO
/// ========================================

if (global.inte) {

    // Verifica se o ID do diálogo é válido
    if (array_length(global.dialogos) <= 0
    || global.id < 0
    || global.id >= array_length(global.dialogos)) {
        caixa = false;
        exit;
    }

    // ========================================
    // 1. POSIÇÃO E TAMANHO DA CAIXA
    // ========================================

    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();

    var _margin_x = 60;
    var _margin_bottom = 40;

    var _boxw = gui_w - (_margin_x * 2);
    var _boxh = 260;

    // Centraliza a caixa horizontalmente
    var _boxx = (gui_w - _boxw) / 2;

    // Posiciona a caixa perto da parte inferior da tela
    var _boxy = gui_h - _boxh - _margin_bottom;

    // Desenha o fundo da caixa de diálogo
    draw_sprite_stretched(
        spr_boxd, 0,
        _boxx, _boxy,
        _boxw, _boxh
    );


    // ========================================
    // 2. CONFIGURAÇÕES DO TEXTO
    // ========================================

    var _padding_x = 120;
    var _padding_y = 40;

    // Posição inicial do texto
    var _text_x = _boxx + _padding_x;
    var _text_y = _boxy + _padding_y;

    // Largura disponível para o texto
    var _text_width = _boxw - (_padding_x * 2);

    // Define a fonte usada nos diálogos
    draw_set_font(Font1);


    // ========================================
	// 3. CABEÇALHO — NOME DO PERSONAGEM
	// ========================================

	var _nome = global.dialogos[global.id].nome;

	// Cor escura da borda
	var _cor_borda = make_colour_rgb(35, 38, 65);

	// Cor clara do nome
	var _cor_nome = make_colour_rgb(190, 205, 255);

	// Espessura da borda
	var _borda = 2;

	// Desenha uma borda uniforme ao redor do nome
	draw_set_color(_cor_borda);

	for (var _dx = -_borda; _dx <= _borda; _dx++) {
	    for (var _dy = -_borda; _dy <= _borda; _dy++) {

	        // Não desenha o centro, apenas o contorno
	        if (_dx != 0 || _dy != 0) {
	            draw_text(
	                _text_x + _dx,
	                _text_y + _dy,
	                _nome
	            );
	        }
	    }
	}

	// Desenha o nome original por cima
	draw_set_color(_cor_nome);
	draw_text(_text_x, _text_y, _nome);


    // ========================================
    // 4. PREPARAÇÃO DO TEXTO PRINCIPAL
    // ========================================

    // Afasta o texto do cabeçalho
    _text_y += 45;

    // Aplica o deslocamento horizontal do parágrafo
    _text_x += paragrafo;

    // Obtém o texto do diálogo atual
    var _texto = global.dialogos[global.id].texto;

    // Arrays que guardam cada caractere e sua cor
    var _chars = [];
    var _cores = [];

    // Controla se os caracteres devem ficar vermelhos
    var _vermelho = false;

    // Separa o texto caractere por caractere
    // O símbolo * alterna entre texto normal e vermelho
    for (var i = 1; i <= string_length(_texto); i++) {

        var _char = string_char_at(_texto, i);

        if (_char == "*") {
            _vermelho = !_vermelho;
        }
        else {
            array_push(_chars, _char);
            array_push(_cores, _vermelho);
        }
    }


    // ========================================
    // 5. CONFIGURAÇÕES DA DIGITAÇÃO
    // ========================================

    // Quantidade total de caracteres
    var _total = array_length(_chars);

    // Quantidade de caracteres que já podem aparecer
    var _visiveis = clamp(global.dialogo_letras, 0, _total);

    // Limites horizontais do texto
    var _inicio_x = _text_x;
    var _limite_x = _text_x + _text_width;

    // Distância vertical entre as linhas
    var _altura_linha = string_height("Ag") + 4;

    // Posição atual de desenho
    var _px = _inicio_x;
    var _py = _text_y;


    // ========================================
    // 6. DESENHAR O TEXTO E QUEBRAR LINHAS
    // ========================================

    for (var j = 0; j < _visiveis; j++) {

        var _c_atual = _chars[j];

        // Quebra de linha manual
        if (_c_atual == "\n") {
            _px = _inicio_x;
            _py += _altura_linha;
            continue;
        }

        // Largura do caractere atual
        var _largura = string_width(_c_atual);

        // Verifica se a palavra inteira cabe na linha
        if (_c_atual != " ") {

            var _palavra_largura = 0;
            var _k = j;

            while (_k < _total) {

                var _c = _chars[_k];

                if (_c == " " || _c == "\n") {
                    break;
                }

                _palavra_largura += string_width(_c);
                _k++;
            }

            // Se a palavra não couber, começa outra linha
            if (_px + _palavra_largura > _limite_x
            && _px > _inicio_x) {
                _px = _inicio_x;
                _py += _altura_linha;
            }
        }

        // Evita deixar um espaço sozinho no fim da linha
        if (_c_atual == " "
        && _px + _largura > _limite_x) {
            _px = _inicio_x;
            _py += _altura_linha;
            continue;
        }

        // Define a cor do caractere
        if (_cores[j]) {
            draw_set_color(make_colour_rgb(255, 0, 0));
        }
        else {
            draw_set_color(make_colour_rgb(164, 176, 232));
        }

        // Desenha o caractere
        draw_text(_px, _py, _c_atual);

        // Avança a posição horizontal
        _px += _largura;
    }


    // ========================================
    // 7. OPÇÕES DE ESCOLHA
    // ========================================

    // Só mostra as opções no ID configurado para a pergunta
    var _dialogo_correto = (
        global.escolha
        && global.id == global.id_dialogo_escolha
    );

    // Verifica se a digitação terminou
    var _texto_completo = global.dialogo_letras >= _total;

    // As opções aparecem depois que o texto termina
    if (_dialogo_correto && _texto_completo) {

        draw_set_color(c_black);

        draw_text(_text_x, _text_y + 75, "Y - Sim");
        draw_text(_text_x + 250, _text_y + 75, "N - Nao");
    }


    // ========================================
    // 8. FINALIZAÇÃO
    // ========================================

    // Restaura a cor padrão e marca a caixa como ativa
    draw_set_color(c_white);
    caixa = true;
}
else {
    // Se não existe diálogo ativo, desativa a caixa
    caixa = false;
}

if (global.documento_aberto) {

    var _largura = sprite_get_width(global.documento_sprite);
    var _altura = sprite_get_height(global.documento_sprite);

    draw_sprite(
        global.documento_sprite,
        0,
        (display_get_gui_width() - _largura) / 2,
        (display_get_gui_height() - _altura) / 2
    );

}