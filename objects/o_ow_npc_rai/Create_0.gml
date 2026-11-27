event_inherited()
link_id = 1

interaction_code = function() {
var heard = memory_get("dialogue", "rai_outside")

	if !heard{
	dialogue_start(["{npc_link(1)}{char(rai)}* Late on the first day?", "{npc_link(1)}{char(rai)}* I'd watch my back if I were you...", "{npc_link(1)}{char(rai)}* Dean doesn't like tardies, heh...", "{npc_link(1)}{char(digi, 2)}* Aren't you also late? I mean you're just standing out here.", "{npc_link(1)}{char(rai)}* W-well, you see, I--", "{npc_link(1)}{char(zeek, 0)}* Yeah Rai, quit being a hypocrite!", "{npc_link(1)}{char(rai)}* ...Whatever."])
	memory_flick("dialogue", "rai_outside", true)
	} else{
	
	dialogue_start("{npc_link(1)}{char(rai)}* ...")

		
	}
}