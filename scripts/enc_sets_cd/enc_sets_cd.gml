function enc_set_frank() : enc_set() constructor {
	debug_name	=	"frank"
    
	enemies = [
		new enemy_frank()
	]
    enemies[0].defeat_marker = 0
    flavor = "* Frank shows his happiness!"
    
    party_actions = {};
    for (var i = 0; i < party_length(); ++i) {
	    struct_set(party_actions, global.party_names[i], [
            new item_s_defaultaction(global.party_names[i]), 
        ]);
	}
    
	enemies_pos = [
		[0, 0, true],
	]
    
    target_calculation = ENC_TARGET.ANY
}