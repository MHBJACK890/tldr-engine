if memory_get("cutscenes", id) {
    instance_destroy()
    exit
}

global.party_names = ["kris"]
var inst = actor_create(o_actor_dean, 168, 52)
inst.s_override = true;
inst.image_speed = 0;

var instD = actor_create(o_actor_digi, 225, 0)
instD.s_override = true;
instD.image_speed = 0;

var instZ = actor_create(o_actor_zeek, 225, 0)
instZ.s_override = true;
instZ.image_speed = 0;

trigger_code = function() {

    cutscene_create()
    cutscene_player_canmove(false)
	cutscene_party_follow(false)
	//cutscene_sleep(300)
	//cutscene_set_variable(o_actor_dean, "sprite_index", spr_dean_left_light)
	//cutscene_sleep(30)
	//cutscene_set_variable(o_actor_dean, "sprite_index", spr_dean_down_light)
	//cutscene_sleep(30)
	//cutscene_set_variable(o_actor_dean, "sprite_index", spr_dean_right_light)
	//cutscene_sleep(30)
	//cutscene_set_variable(o_actor_dean, "sprite_index", spr_dean_down_light)
	cutscene_dialogue([
	"{char(dean, 0)}* ...It appears half the class is missing.",
	"{char(dean, 0)}* If no other students enter, then I shall start the introductions early.",
	"{char(dean, 0)}* ...I'll give it to the count of five.",
	"{char(dean, 0)}* One...{s(60)}Two...{s(60)}Thre-{e}"
	])
	cutscene_func(function(){
	audio_play(snd_impact)
	screen_shake(16, 0.2)
	})
	cutscene_set_variable(o_door, "image_index", 1)
	cutscene_set_variable(o_actor_dean, "sprite_index", spr_dean_right_light)
	cutscene_sleep(45)
	cutscene_dialogue([
	"{char(dean, 0)}* ...I retract my statement.",
	"{char(dean, 0)}* Get to your seats."
	])

    cutscene_actor_move(o_actor_kris, new actor_movement(225, 113, , , 4.4), true)
    cutscene_actor_move(o_actor_kris, new actor_movement(245, 113, , , 4.4), true)
	cutscene_actor_move(o_actor_kris, new actor_movement(245, 157, , , 4.4), true)
    cutscene_actor_move(o_actor_kris, new actor_movement(154, 157, , , 4.4), true)
	cutscene_set_variable(o_actor_kris, "sprite_index", spr_kris_up_light)
	cutscene_actor_override(o_actor_kris, true)
	cutscene_set_variable(o_actor_kris, "image_speed", 0)
	cutscene_set_variable(o_actor_kris, "image_index", 0)

    cutscene_actor_move(o_actor_digi, new actor_movement(225, 113, , , 4.4), true)
    cutscene_actor_move(o_actor_digi, new actor_movement(245, 113, , , 4.4), true)
	cutscene_actor_move(o_actor_digi, new actor_movement(245, 196, , , 4.4), true)
    cutscene_actor_move(o_actor_digi, new actor_movement(97, 196, , , 4.4), true)
	cutscene_set_variable(o_actor_digi, "sprite_index", spr_digi_up_light)

	cutscene_actor_override(o_actor_digi, true)
    cutscene_set_variable(o_actor_digi, "image_speed", 0)
	cutscene_set_variable(o_actor_digi, "image_index", 0)
	cutscene_set_variable(o_actor_dean, "sprite_index", spr_dean_down_light)

	cutscene_actor_move(o_actor_zeek, new actor_movement(225, 113, , , 4.4), true)
    cutscene_actor_move(o_actor_zeek, new actor_movement(245, 113, , , 4.4), true)
	cutscene_actor_move(o_actor_zeek, new actor_movement(245, 157, , , 4.4), true)
    cutscene_actor_move(o_actor_zeek, new actor_movement(212, 157, , , 4.4), true)
	cutscene_set_variable(o_actor_zeek, "sprite_index", spr_zeek_up_light)
	cutscene_set_variable(o_actor_zeek, "image_speed", 0)
	cutscene_set_variable(o_actor_zeek, "image_index", 0)
	cutscene_actor_override(o_actor_zeek, true)
	cutscene_sleep(45)
	cutscene_dialogue([
	"{char(dean, 0)}* ...You should know the supplies from your preparation email.",
	"{char(dean, 0)}* Get out your math textbooks. Page 10.",
	"{char(dean, 0)}* Your professer should be here...shortly, I'd hope.",
	"{char(dean, 0)}* In the meantime, feel free to introduce yourselves.",
	"{char(dean, 0)}* "
	

	])
	
	cutscene_play()

}