
#region CONFIGURAÇÃO

global.inv_aberto = false;
global.inv_dialogo = false;

inv_x = 0;
inv_y = 0;

inv_inicio_x = 48;
inv_inicio_y = 50;

inv_slot = 128;
inv_espaco = 16;

inv_colunas = 3;
inv_linhas = 3;

inv_selecionado = -1;
inv_arrastando = -1;

inv_menu = false;
inv_menu_acao = "";

inv_menu_x = 0;
inv_menu_y = 0;
inv_menu_indice = -1;

#endregion


#region TABELA DE ITENS

inv_nomes = [];
inv_sprites = [];

var _arquivo = file_text_open_read("inventario.csv");

if (_arquivo != -1) {

    // Ignora o cabeçalho
    file_text_readln(_arquivo);

    while (!file_text_eof(_arquivo)) {

        var _linha = file_text_read_string(_arquivo);
        file_text_readln(_arquivo);

        if (string_length(_linha) > 0) {

            var _virgula = string_pos(",", _linha);

            if (_virgula > 0) {

                var _nome = string_trim(
                    string_copy(_linha, 1, _virgula - 1)
                );

                var _frame_texto = string_trim(
                    string_delete(_linha, 1, _virgula)
                );

                var _frame = -1;

                if (_frame_texto != "") {
                    _frame = real(_frame_texto);
                }

                array_push(inv_nomes, _nome);
                array_push(inv_sprites, _frame);

            }

        }

    }

    file_text_close(_arquivo);

}
else {
    show_debug_message("ERRO: inventario.csv não encontrado!");
}

#endregion

