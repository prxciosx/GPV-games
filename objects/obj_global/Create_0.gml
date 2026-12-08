global.ini = true;

camera = view_camera[0];

global.inte = false;


global.dialogos = [];

global.dialogos = [];

global.dialogo_letras = 0;
global.dialogo_timer = 0;
global.dialogo_id_anterior = -1;

global.escolheu = false;

var arq = file_text_open_read("dialogos.csv");

if (arq != -1) {

    // Pula o cabeçalho
    file_text_readln(arq);

    while (!file_text_eof(arq)) {

        var linha = file_text_readln(arq);

        if (string_trim(linha) != "") {

            var primeiro = string_pos(";", linha);

            if (primeiro > 0) {

                var segundo_trecho = string_delete(
                    linha,
                    1,
                    primeiro
                );

                var segundo = string_pos(";", segundo_trecho);

                if (segundo > 0) {

                    var id_texto = string_copy(
                        linha,
                        1,
                        primeiro - 1
                    );

                    var personagem = string_copy(
                        segundo_trecho,
                        1,
                        segundo - 1
                    );

                    var texto = string_delete(
                        segundo_trecho,
                        1,
                        segundo
                    );

                    array_push(global.dialogos, {
                        id: real(id_texto),
                        nome: string_trim(personagem),
                        texto: string_trim(texto)
                    });
                }
            }
        }
    }
	
    file_text_close(arq);
}

global.haskey1 = false;
global.haskey2 = false;
global.abriuporao = false;

global.stun = false;

caixa = false;

global.id = 0;
global.id_max = 1;

global.escolha = false;
global.id_escolha1 = 0;
global.id_escolha2 = 0;
global.id_dialogo_escolha = noone;

paragrafo = 20;

global.day = 1;
global.daycount = 0;
global.day_text = "";

global.Gato_lyka = "rasgado"
global.Missao_Benjamin = "";
global.Missao_Lyka = "";
global.salvou_dia_lyka = false;
global.Diamlyka = 0;
global.salvou_dia = false;

fade_lyka = false;
lyka_fim = false
global._tem_cigarro = false;
global.Missao_Celina = "";
global.talkCelina= false;

global.documento_aberto = false;
global.documento_sprite = -1;
global.jornal_sab = false;

global.final_bom = false;
global.final_bom_dia = 0;
Setou_dia = false;