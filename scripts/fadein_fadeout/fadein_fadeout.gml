function fadein_fadeout(_target_room = noone) {
    var _fade = instance_create_depth(0, 0, 0, obj_fade);
    _fade.target_room = _target_room;
    return _fade;
}