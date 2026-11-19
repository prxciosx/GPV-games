function camera(){
	var p = instance_find(obj_player, 0);

if (p != noone) {

    var camw = camera_get_view_width(camera);
    var camh = camera_get_view_height(camera);

    var camx = p.x - camw / 2;
    var camy = p.y - camh / 2;

    camx = clamp(camx, 0, max(0, room_width - camw));
    camy = clamp(camy, 0, max(0, room_height - camh));

    camera_set_view_pos(camera, camx, camy);
}
}