global.party_names = [   // <-- if you wish to change the default team members, change them here
    "kris"//, "torr", "digi"
]


var inst = actor_create(party_get_obj("digi"), 165, 320)

inst.sprite_index = spr_digi_up_light
inst.image_speed = 0



trigger_code = function(){
fader_fade(1, 0, 360)

cutscene_create(true)

cutscene_player_canmove(false)
cutscene_func(function(){
party_set_state("kris", "eyesclosed")
})
//cutscene_audio_play(snd_knock, false, 0.5)
//cutscene_sleep(120)
    cutscene_dialogue([
        "{voice(snd_text_digi_vari1)}{pitch(0.8, 1)}{effect(1)}* Jaaaack..{effect(0)}?",
    ],, true, true)


    cutscene_dialogue([

        "{voice(snd_text_digi_vari1)}{pitch(0.8, 1)}{effect(1, 2)}* It's time to wake up...",
		"{voice(snd_text_digi_vari1)}{pitch(0.8, 1)}{effect(1)}* ...{effect(0)}",
		"{voice(snd_text_digi_vari1)}{pitch(0.8, 1)}* ...",
		"{voice(snd_text_digi_vari1)}{pitch(0.8, 1)}{effect(2)}* WAKE THE HELL UP, DUDE!!!"
    ],, true)
cutscene_sleep(60)
cutscene_audio_play(snd_bump)
    cutscene_func(function() {
screen_shake(2, 0.2)
    })
	cutscene_sleep(10)
	cutscene_audio_play(snd_bump)
    cutscene_func(function() {
screen_shake(4, 0.2)
    })
	cutscene_sleep(10)
	cutscene_audio_play(snd_bump)
    cutscene_func(function() {
screen_shake(6, 0.2)
    })
	cutscene_sleep(50)
	
	cutscene_audio_play(snd_impact)
	    cutscene_func(function() {
screen_shake(16, 0.2)
    })
	cutscene_sleep(70)
		
cutscene_actor_move(o_actor_digi, new actor_movement(
        0,
        -150,
        60,, 0.8, DIR.UP, false
    ), true)
    cutscene_set_variable(o_actor_digi, "dir", DIR.RIGHT)
	cutscene_set_variable(o_actor_digi, "sprite_index", spr_digi_right_light_frown)
	cutscene_actor_override(o_actor_digi, true)
	cutscene_animate(5, 0, 10, "linear", o_actor_digi, "shake")

	cutscene_sleep(40)

	cutscene_dialogue([
	"{char(digi, 14)}* Whuh-{c}{char(digi, 17)}{effect(2)}* Get out of bed, numb-nuts!",

	], , true)
	

	
		cutscene_actor_move(o_actor_digi, new actor_movement(
        50,
        0,
        ,, 5.8, DIR.RIGHT, false
    ), true)
	cutscene_sleep(20)
	cutscene_set_variable(o_actor_digi, "sprite_index", spr_digi_kick)
	cutscene_actor_override(o_actor_digi, true)
	cutscene_audio_play(snd_impact)
		    cutscene_func(function() {
				
screen_shake(28, 0.2)
    })

	cutscene_sleep(12)
	cutscene_set_variable(o_actor_digi, "sprite_index", spr_digi_right_light_frown)
	cutscene_actor_override(o_actor_digi, true)

	cutscene_set_variable(party_get_obj("kris"), "sprite_index", spr_kris_down_light)

		cutscene_actor_move(o_actor_digi, new actor_movement(
        -25,
        0,
        ,, 5.8, DIR.RIGHT, false
    ), true)
	cutscene_set_variable(o_actor_digi, "sprite_index", spr_digi_right_light_frown)
	cutscene_actor_override(o_actor_digi, true)

cutscene_func(function(){
	party_set_state("kris", "")
	})
	cutscene_sleep(40)
	cutscene_audio_play(snd_blink, false)
cutscene_func(function(){
	party_set_state("kris", "eyesclosed")
	})
	cutscene_sleep(40)
	cutscene_audio_play(snd_blink, false)
cutscene_func(function(){
	party_set_state("kris", "")
	})
	cutscene_sleep(15)

	cutscene_dialogue("{char(digi, 6)}* Oops...I didn't mean to slam it that hard...You good?", , true) //{p}{c}{choice(`Nah, it's fine.`, `Sure you didn't.`, `...`)}
        cutscene_choicer([
			new text_typer_choice("Yeah, I'm fine"),
			new text_typer_choice("Sure you didn't"),
            new text_typer_choice("..."),
        ], true, true);
		
		
		
		
cutscene_func(function(){



cutscene_create()

    		if global.temp_choice == 2 {

                        cutscene_create()
                        cutscene_player_canmove(false)

    			cutscene_dialogue(
				
				
				
				"{char(digi, 11)}* ...Uhh, okay. {mini(`(Would've preferred a response...)`, digi, 1)}"//,
								//"{char(digi, 11)}{speed(0.3)}* ...",
								//"{char(digi, 11)}{speed(1)}* ANYWAYS WE GOTTA GO C'MON!"]
				
				
				, , true)
    	cutscene_wait_until(function() { 
    		return !instance_exists(o_ui_dialogue) 
    	})	
                                cutscene_play()
                                
                                return -1
			
				}  



    		if global.temp_choice == 1 {
          
                                      cutscene_create()
                        cutscene_player_canmove(false)
    			cutscene_dialogue("{char(digi, 11)}* Alright, smartass, how about you get going, than we can bicker?", , true)
      	cutscene_wait_until(function() { 
    		return !instance_exists(o_ui_dialogue) 
    	})	
							  cutscene_play()
                                
                                return -1
			}  



    		if global.temp_choice == 0 {
                                    cutscene_create()
                        cutscene_player_canmove(false)
                
    			cutscene_dialogue("{char(digi, 13)}* Phew...{s(20)}{char(digi, 12)}Alright, c'mon. Let's go already!", , true)

				}
				
    	cutscene_wait_until(function() { 
    		return !instance_exists(o_ui_dialogue) 
    	})
		cutscene_play()
                                return -1
				


			})
				
    	cutscene_wait_until(function() { 
    		return !instance_exists(o_ui_dialogue) 
    	})
					cutscene_actor_move(o_actor_digi, new actor_movement(
        -50,
        0,
        ,, 3.8, DIR.LEFT, false
    ), false)
					cutscene_actor_move(party_get_obj("kris"), new actor_movement(
        -40,
        0,
        ,, 2, DIR.LEFT, false
    ), true)
	    cutscene_func(function() {
        var inst = o_actor_digi.id
        
        array_push(global.party_names, "digi")
        party_member_create("digi", true, inst.x, inst.y)
        instance_destroy(inst)

    })
    cutscene_sleep(10)
	    cutscene_party_follow(true)
    cutscene_party_interpolate()
	cutscene_player_canmove(true)
	cutscene_play()

}

