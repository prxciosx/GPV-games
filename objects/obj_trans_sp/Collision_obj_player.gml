event_perform(ev_create, 0);
if (key) {
    if (place_meeting(x, y, obj_player)
    && keyboard_check_pressed(ord("X"))
    && !global.stun) {
        fadein_fadeout(s);
    }
}
else {
    dialogue_text(idd, idd_max, false, -1, -1, -1);
}