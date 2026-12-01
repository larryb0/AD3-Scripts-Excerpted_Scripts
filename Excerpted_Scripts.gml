function collision (target) {
	if (place_meeting(x + hsp, y, target) and key_right) {
		hsp = RATE.STOP;
	}
	else if (place_meeting(x - hsp, y, target) and key_left) {
		hsp = RATE.STOP;
	}
	if (place_meeting(x,y - vsp, target) and key_up) {
		vsp = RATE.STOP;
		scale_change_rate = 0;
	}
	else if (place_meeting(x,y + vsp, target) and key_down) {
		vsp = RATE.STOP;
		scale_change_rate = RATE.STOP;
	}	
}