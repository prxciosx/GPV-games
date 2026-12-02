if (room == Sala && salaa != Sotao){
	x = obj_trans_sp.x
	y = obj_trans_sp.y
} else{
	if (room == Sala){
		x = 2336;
		y = 1088;
	}
}
if (room == Sotao){
	x = 864;
	y = 1120;
}
if (room == Porao && !global.ini){
	x = obj_trans_ps.x
	y = obj_trans_ps.y
}