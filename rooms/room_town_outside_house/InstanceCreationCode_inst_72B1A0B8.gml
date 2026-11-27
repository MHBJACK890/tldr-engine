
if memory_get("cutscenes", id) {
    instance_destroy()
	instance_destroy(inst_68A8BFE9)
	exit
}

trigger_code = function() {
	zeekig = actor_create(o_actor_zeek, 215, o_actor_kris.y)
zeekig.s_override = true
instance_deactivate_object(inst_68A8BFE9)

cutscene_create()
cutscene_player_canmove(false)
cutscene_dialogue("{char(zeek, 0)}* H-hey, wait up!")
cutscene_actor_move(o_actor_zeek, new actor_movement(450, o_actor_kris.y, 70))
cutscene_audio_play(snd_mouse)
cutscene_set_variable(o_actor_zeek, "image_speed", 1)
cutscene_set_variable(o_actor_zeek, "sprite_index", spr_zeek_tired_right)
cutscene_actor_override(o_actor_zeek, true)
cutscene_dialogue("{char(zeek, 6)}* Whew...that was a workout...{mini(`You ran fifteen feet.`, digi, 11)}")
cutscene_set_variable(o_actor_zeek, "image_speed", 0)
cutscene_set_variable(o_actor_zeek, "sprite_index", spr_zeek_right_light)
cutscene_actor_override(o_actor_zeek, true)
cutscene_dialogue(
[
"{char(zeek, 0)}* S-shut up!",
"{char(zeek, 4)}* ...",
"{char(zeek, 2)}* ...Okay, actually, don't shut up.{char(zeek, 3)} I like hearing your voice...",
"{char(digi, 6)}* ...",
"{char(digi, 21)}* A-alright, stop with the flattery! We both know you're not my type!",
"{char(zeek, 7)}* ...I know...",
"{char(zeek, 3)}* Anyways! Let's go to class, fellas!",
"{char(digi, 17)}* You're not following us to school.",
"{char(zeek, 2)}* Yeah I am! What do you mean?",
"{char(digi, 22)}* Oh my {ten_word(grand_prize)} god...",
"{char(zeek, 3)}* Welp, off we go!"

])
    cutscene_audio_play(mus_charjoin)
    cutscene_dialogue("* (...Zeek joined your party.)")
    
    cutscene_func(function() {
        var inst = o_actor_zeek.id
        
        array_push(global.party_names, "zeek")
        party_member_create("zeek", true, inst.x, inst.y)
        instance_destroy(inst)

    })
    cutscene_sleep(10)
    
    cutscene_func(music_resume, 0)
    cutscene_func(method(self, function() {
        music_resume(0)
        music_fade(0, 1, 30)
        memory_flick("cutscenes", id)
    }))
    
    cutscene_party_follow(false)
	cutscene_sleep(10)
    cutscene_player_canmove(true)
	cutscene_play()


}