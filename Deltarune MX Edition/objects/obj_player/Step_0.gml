var up_key = keyboard_check(vk_up)
var down_key = keyboard_check(vk_down)
var left_key = keyboard_check(vk_left)
var right_key = keyboard_check(vk_right)

if (can_move){
	if(keyboard_check(vk_shift) or keyboard_check(ord("X"))){
		move_spd = run_spd
	} else{
		move_spd = walk_spd
	}

	xspd = (right_key - left_key) * move_spd
	yspd = (down_key - up_key) * move_spd

	if(place_meeting(x + xspd, y, obj_collider)){
	
		xspd = 0
	
	}

	if(place_meeting(x, y + yspd, obj_collider)){
	
		yspd = 0
	
	}

	x += xspd
	y += yspd

	if (xspd > 0){
		sprite_index = spr_kriswr
		} else if (xspd < 0){
			sprite_index = spr_kriswl
		}
		if (yspd > 0){
			sprite_index = spr_kriswd
		} else if (yspd < 0){
			sprite_index = spr_kriswu
		}

		if(xspd != 0 or yspd != 0){
			image_speed = 1
		} else{
			image_speed = 0
			image_index = 0
		}

		x[0] = round(x[0.1])
		y[0] = round(y[0.1])

		if(sprite_index = spr_kriswd){
			facing_direction = 2
		}

		if(sprite_index = spr_kriswu){
			facing_direction = 3
		}

		if(sprite_index = spr_kriswr){
			facing_direction = 0
		}

		if(sprite_index = spr_kriswl){
		facing_direction = 1
		}
	}
	
if can_move = false{
	image_index = 0
	image_speed = 0
}
