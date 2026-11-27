function enemy_frank() : enemy() constructor {
	// base info
	name = "Frank"
	obj = o_actor_e_frank
	
	// stats
	hp =		90
	max_hp =	90
	attack =	2
	defense =	1
	status_effect = ""
    carrying_money = 0
    element = undefined
	
	
	mercy =	0
    mercy_add_pity_percent = 20
    can_spare = true
	no_mercy_text = "* But the name wasn't YELLOW!"
    
	tired =	false
    low_hp_tired = true // whether the enemy should turn tired when hp is low
    low_hp_tired_threshold = 1/2 // if the hp is below this threshold, the enemy will become tired if low_hp_tired is true
	
	// acts
	acts = [
		{
			name: loc("enc_act_check"),
			desc: "Gather Info",
			party: [],
            tp_cost: 0, // optional, 0 by default
            color: c_white, // color of the act. can be callable
            
            enabled: true, // optional, true by default. can also be callable
            perform_act_anim: true, // optional, true by default
            return_to_idle_sprites: true, // optional, true by default
            
			exec: function(enemy_slot, user_index) {
				encounter_scene_dialogue(["* FRANK - This baby draco is quite cute.", "* Looks similar to Torrent..?"])
			},
            exec_args: []
		},
		
				{
			name: "Head Pat",
			desc: "100% Mercy",
			party: [],
            tp_cost: 16, // optional, 0 by default
            color: c_white, // color of the act. can be callable
            
            enabled: true, // optional, true by default. can also be callable
            perform_act_anim: true, // optional, true by default
            return_to_idle_sprites: true, // optional, true by default
            
			exec: function(slot, user) {

			dialogue =				"happi levels HIGH!"
							cutscene_create()
				cutscene_enc_wait(true)
				
				cutscene_func(enc_enemy_add_spare, [slot, 100])
				cutscene_func(function(user) {
					var o = party_get_inst(user)
					o.sprite_index = asset_get_index("spr_bjack_smile")
					
					var inst = afterimage(.03,o)
					inst.speed = 1
					inst = afterimage(.04, o)
					inst.speed = 2
                    
                    var a = animate(.5, 1, 4, anime_curve.linear, o, "flash")
                        a._add(0, 6, anime_curve.linear)
                        a._start()
				}, user)
				
				cutscene_dialogue(["* You patted Frank's head!", "* He seemed to enjoy it..!"])
                cutscene_actor_dialogue("Happi lvls hiiii!", o_actor_e_frank, , , true, ACTORDIALOGUE_SIDE.FROM_RIGHT)
				cutscene_enc_wait(false)
				cutscene_play()
			},
            exec_args: []
		},
		
		
	]
	acts_special = {}
	acts_special_desc = loc("enc_ui_label_standard")
	
	// text
	dialogue =				"happi :D" // can be a function (can accept slot argument as arg0)
	dia_bubble_off_x =		0
	dia_bubble_off_y =		0
    dia_bubble_off_type =	BUBBLE_RELATIVE.TO_DEFAULT_POS
	dia_bubble_sprites =	[spr_ui_enc_dialogue_box, spr_ui_enc_dialogue_spike]
	
	turn_object = o_turn_frank
	
    // misc
    freezable = true
    defeat_marker = 0 // marker id
    run_away = false // if set to false, if dealt fatal damage the enemy will die
    hurt_sound = snd_hurt
    
    // sprites
    s_idle = spr_e_frank_idle
    s_spare = spr_e_frank_spare
    s_hurt = spr_e_frank_hurt
    
	// misc (in-fight events)
    ev_init =           -1 // called 1 frame after o_enc is created
    ev_pre_dialogue =   "happi :D"
    ev_party_exec =     -1
	ev_dialogue =	    -1
	ev_turn =	  	    -1
    ev_turn_start =     -1
	ev_post_turn =	    -1
    ev_win =            -1
    ev_hurt =           -1 // called when the enemy is hurt
	
	// recruit
	recruit = new enemy_recruit_frank()
	
	// system
	actor_id =	-1
	slot =		-1
    
    // methods
    __defeat = method(self, function(way_of_defeat = undefined) {
        if instance_exists(o_enc) {
            if !is_undefined(way_of_defeat)
                o_enc.encounter_data.enemies[slot] = way_of_defeat
            o_enc.earned_money += carrying_money // add money
        }
    })
    
    __run_defeat = method(self, function() {
        actor_id.run_away = true
        audio_play(snd_defeatrun)
        
        __defeat("ran away")
        if !recruit_islost(self) {
            instance_create(o_text_hpchange, actor_id.x, actor_id.s_get_middle_y(), actor_id.depth - 100, {
                draw: "lost",
                mode: TEXT_HPCHANGE_MODE.SCALE,
            })
            recruit_lose(self)
        }
    })
    __fatal_defeat = method(self, function() {
        with actor_id
            instance_create(o_eff_fatal_damage, x, y, depth, {
                sprite_index: other.s_hurt,
                image_xscale: image_xscale,
                image_yscale: image_yscale,
                image_index: image_index,
                image_speed: 0,
                shake: 6,
            })
        instance_destroy(actor_id)
        
        __defeat("fatal")
        if !recruit_islost(self)
            recruit_lose(self)
    })
    __freeze_defeat = method(self, function() {
        animate(0, 1, 20, "linear", actor_id, "freeze")
        
        with actor_id
            instance_create(o_text_hpchange, x, s_get_middle_y(), depth - 100, {
                draw: "frozen",
                mode: TEXT_HPCHANGE_MODE.SCALE,
            })
        audio_play(snd_petrify)
        
        if !recruit_islost(self)
            recruit_lose(self)
        __defeat()
    })
}