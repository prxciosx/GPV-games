function view_document(sprite, idd, idd_max) {

    if (!global.documento_aberto) {
        global.documento_aberto = true;
        global.documento_sprite = sprite;
    }

    dialogue_text(idd, idd_max, false, 0, 0, 0);

    if (!global.inte) {
        global.documento_aberto = false;
        global.documento_sprite = -1;
    }

}