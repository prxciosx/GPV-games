#region MOVIMENTAÇÃO

guarda_andando = false;
guarda_alvo_x = x;
guarda_tempo = random_range(4, 8);
guarda_velocidade = 48;

sprite_index = spr_guarda_idle;
image_speed = 0;
image_xscale = 1;

#endregion

has_iten = false;
scan = false;
iten = "Carteira de Cigarro";

depth = -2;