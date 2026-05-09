var _move = keyboard_check(vk_up);
var _hor = keyboard_check(vk_right) - keyboard_check(vk_left);
var _fire = mouse_check_button_pressed(mb_left);

var _gp = global.gamepad_main;
if (_gp != undefined)
{
	_move += gamepad_button_value(_gp, gp_shoulderrb);
	_hor += gamepad_axis_value(_gp, gp_axislh);
	_fire += gamepad_button_check_pressed(_gp, gp_face1);
}

_move = clamp(_move, 0, 1);
_hor = clamp(_hor, -1, 1);
_fire = clamp(_fire, 0, 1);

if _move
{
	motion_add(image_angle, 0.1 * _move);	
}

if _hor != 0
{
	image_angle -= 4 * _hor;
}

move_wrap(true, true, 0);

if (_fire)
{
	instance_create_layer(x, y, "Instances", obj_bullet);
	audio_play_sound(snd_shoot, 0, false, 5, 0, random_range(0.8, 1.2));
	
	if (powerup == 1)
	{
		var _bullet = instance_create_layer(x, y, "Instances", obj_bullet);
		_bullet.direction += 10;
		_bullet = instance_create_layer(x, y, "Instances", obj_bullet);
		_bullet.direction -=10
	}
		
}