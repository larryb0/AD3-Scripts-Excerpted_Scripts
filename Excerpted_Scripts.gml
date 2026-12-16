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
	if (floor(x) = oColl_Shop_Exit.x and floor(y) = oColl_Shop_Exit.y) {
		hsp = RATE.STOP;
		instance_destroy();
	}
	else {
		hsp = RATE.DEFAULT;
		sprite_index = sSkeleton_Right_1;
		image_speed = RATE.DEFAULT;
	}
}

function stop_and_checkout (objectid) {
	if (place_meeting(x + hsp, y, objectid)) {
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

function stop_and_take (objectid, shopping_variant) {
	if (shopping_variant) {
		switch (sign(floor(objectid.x - x))) {
			case 1 :
				hsp = RATE.DEFAULT;
				sprite_index = sSkeleton_Right_1;
				image_speed = RATE.DEFAULT;
			break;
			
			case -1 :		
				hsp = -RATE.DEFAULT;
				sprite_index = sSkeleton_Left_1;
				image_speed = RATE.DEFAULT;
			break;
			
			case 0 :			
				hsp = RATE.STOP;
				previous_state = "SHOPPING"
				sprite_index = sSkeleton_Up_1;
				image_speed = RATE.STOP;
				image_index = 0;
				state_switch(state_delay);
			break;
		}
	}
}

function moveto_y(objectid, function_on_arrival, shopping_variant = false) {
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
			if (shopping_variant) {
				switch (sign(objectid.x - x)) {
					case -1 :
						hsp = -RATE.DEFAULT/2;
					break;
					
					case 1 :
						hsp = RATE.DEFAULT/2;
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
			script_execute(function_on_arrival, objectid, shopping_variant);
		break;
	}
}

function display_text (target_string) {
	draw_text_ext(x - sprite_dimensions.half_width + textbox.dimension_variables.x_offset,y - sprite_dimensions.half_height + textbox.dimension_variables.y_offset,target_string,textbox.dimension_variables.line_separation,x + sprite_dimensions.half_width - textbox.dimension_variables.x_offset);
}