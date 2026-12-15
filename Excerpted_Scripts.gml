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

function leave_shop () {
	if (x = oColl_Shop_Exit.x and y = oColl_Shop_Exit.y) {
		hsp = RATE.STOP;
		instance_destroy();
	}
	else {
		hsp = RATE.DEFAULT;
		sprite_index = sSkeleton_Right_1;
		image_speed = RATE.DEFAULT;
	}
}

function stop_and_checkout () {
	if (place_meeting(x + hsp, y, oShopkeep)) {
		hsp = RATE.STOP;
		previous_state = "CHECKOUT";
		state_switch(state_delay);
	}
	else {
		hsp = -RATE.DEFAULT;
		sprite_index = sSkeleton_Left_1;
		image_speed = RATE.DEFAULT;
	}	
}

function move_to(objectid, function_on_arrival, variant = false) {
	switch (sign(objectid.y - y)) {
		case 1 :
			vsp = RATE.DEFAULT;
			sprite_index = sSkeleton_Down_1;
			image_speed = RATE.DEFAULT;
		break;
		
		case -1 :
			vsp = -RATE.DEFAULT;
			sprite_index = sSkeleton_Up_1
			image_speed = RATE.DEFAULT;
			if (variant) {
				switch (sign(objectid.x - x)) {
					case -1 :
						hsp = -RATE.DEFAULT;
					break;
					
					case 1 :
						hsp = RATE.DEFAULT;
					break;
					
					case 0 :
						hsp = RATE.STOP;
					break;
				}
			}
		break;
		
		case 0 :
			vsp = RATE.STOP;
			sprite_index = sSkeleton_Down_1;
			image_speed = RATE.STOP;
			script_execute(function_on_arrival);
		break;
	}
}