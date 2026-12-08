
function inventory_interact(_nome, _player) {

    show_debug_message("Item selecionado: [" + _nome + "]");

    switch (_nome) {

        case "Senhor Meia Noite - Rasgado":

            var _tem_olho = false;
            var _tem_fio = false;
            var _tem_agulha = false;

            for (var i = 0; i < array_length(_player.inventario); i++) {

                var _item = _player.inventario[i];

                if (_item == "Olho Verde") {
                    _tem_olho = true;
                }

                if (_item == "Fios Soltos") {
                    _tem_fio = true;
                }

                if (_item == "Agulha de Costura") {
                    _tem_agulha = true;
                }
            }

            show_debug_message("Olho: " + string(_tem_olho));
            show_debug_message("Fio: " + string(_tem_fio));
            show_debug_message("Agulha: " + string(_tem_agulha));

            if (_tem_olho && _tem_fio && _tem_agulha) {
                return true;
            }

            show_debug_message("Faltam materiais para costurar.");
            return false;


        case "Celular Danificado":

            // O celular sempre pode ser utilizado.
            // O resultado depende de ter assistido ao jornal.
            return true;

    }

    show_debug_message("Item sem interação configurada: " + _nome);

    return false;
}
