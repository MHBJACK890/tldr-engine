event_inherited()
link_id = 1

interaction_code = function() {

var _heard = memory_get("npcs", "zeekstuck")

if !_heard{
	dialogue_start(
	["{npc_link(1)}{char(zeek, 0)}* Urghh...{effect(2)}Stupid{effect(0)} basketball...ugh...{effect(0)}",
	"{npc_link(1)}{char(zeek, 3)}* ...Oh! Hey Digi!",
	"{npc_link(1)}{char(zeek, 4)}* ...And uh, hello, Jack.",
"{char(digi, 17)}* What's your problem with Jack?{mini(`Nothing!  Nothing at all...`, zeek, 1)}"]
	)
	memory_flick("npcs", "zeekstuck", true)
} else{
	
	dialogue_start(
	[	"{npc_link(1)}{char(zeek, 4)}* ...So uh, a little help..? I'm kinda stuck hanging here.",
"{char(digi, 10)}* Uhh no, yeah, you got that.",
"{npc_link(1)}{char(zeek, 5)}* Seriously, dude?",
]

	)
	
}
	
	
	instance_activate_object(inst_72B1A0B8)
	
}
