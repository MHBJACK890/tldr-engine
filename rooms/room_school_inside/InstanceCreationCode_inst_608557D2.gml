execute_code = function() {
    
	cutscene_create()
    cutscene_player_canmove(false)
    

    	cutscene_dialogue("(* You're not a creep, you know this.)");
	cutscene_player_canmove(true)
	cutscene_play()
}