var dt = delta_time / 1000000;

if (fading) {
    alpha = min(alpha + fade_speed * dt, 1);

    if (alpha >= 1) {
        fading = false;

        if (target_room != noone) {
            room_goto(target_room);
        }
    }
}
else {
    black_timer += dt;

    if (black_timer >= black_time) {
        alpha = max(alpha - fade_speed * dt, 0);

        if (alpha <= 0) {
            instance_destroy();
			global.stun = false;
        }
    }
}