
var _player = instance_find(obj_player, 0);

if (_player == noone) exit;

var _concertou = false;


// Só permite conversar nos dias configurados
if ((global.day == 3) or (global.day >= 5 and global.day < 7)) {

    #region DIALOGO

    if (talk) {

        switch (global.Gato_lyka) {


            // PRIMEIRA CONVERSA: ENTREGA DO BRINQUEDO RASGADO

            case "rasgado":

                dialogue_text(
                    idd,
                    idd_max,
                    escolha,
                    idd_escolha1,
                    idd_escolha2,
                    idd_dialogo_escolha
                );

                if (
                    global.inte
                    && global.id_dialogo_escolha == idd_dialogo_escolha
                    && global.escolheu
                ) {

                    var _tem_item = false;

                    for (var i = 0; i < array_length(_player.inventario); i++) {

                        if (_player.inventario[i] == iten) {
                            _tem_item = true;
                            break;
                        }

                    }

                    if (!_tem_item) {
                        array_push(_player.inventario, iten);
                    }

                    global.Gato_lyka = "";

                }

            break;


            // AGUARDANDO O JOGADOR CONSERTAR O BRINQUEDO

            case "":

                // Procurar o brinquedo consertado no inventário

                for (var i = 0; i < array_length(_player.inventario); i++) {

                    if (_player.inventario[i] == "Senhor Meia Noite - Consertado") {

                        // GUARDAR A POSIÇÃO REAL DO ITEM
                        pos_gato = i;

                        _concertou = true;
                        break;

                    }

                }

                // Confirmar o conserto

                if (_concertou) {

                    global.Gato_lyka = "Concertado";

                    if (!global.salvou_dia) {

                        global.Diamlyka = global.day;
                        global.salvou_dia = true;

                    }

                }

                // Diálogos enquanto aguarda

                if (!_concertou) {

                    if (missao) {
                        idd = 45;
                        idd_max = 51;
                    }
                    else {
                        idd = 52;
                        idd_max = 55;
                    }

                    escolha = false;
                    idd_dialogo_escolha = 0;
                    idd_escolha1 = 0;
                    idd_escolha2 = 0;

                    dialogue_text(
                        idd,
                        idd_max,
                        escolha,
                        idd_escolha1,
                        idd_escolha2,
                        idd_dialogo_escolha
                    );

                }

            break;


            // BRINQUEDO CONSERTADO: PRÓXIMA CONVERSA

            case "Concertado":

                idd = 45;
                idd_max = 51;

                escolha = false;
                idd_dialogo_escolha = 0;
                idd_escolha1 = 0;
                idd_escolha2 = 0;

                if (!missao) {

                    dialogue_text(
                        idd,
                        idd_max,
                        escolha,
                        idd_escolha1,
                        idd_escolha2,
                        idd_dialogo_escolha
                    );

                }

                // CONCLUIR A MISSÃO APÓS O DIÁLOGO

                if (
                    !missao
                    && global.inte
                    && global.id_max == idd_max
                    && global.id >= idd_max - 1
                ) {

                    // Procurar novamente o brinquedo pelo NOME
                    // para não depender de uma posição antiga.

                    for (var i = 0; i < array_length(_player.inventario); i++) {

                        if (_player.inventario[i] == "Senhor Meia Noite - Consertado") {

                            _player.inventario[i] = "";
                            break;

                        }

                    }

                    missao = true;
                    global.Missao_Lyka = "concluida";

                }

            break;

        }

    }

    #endregion

}
