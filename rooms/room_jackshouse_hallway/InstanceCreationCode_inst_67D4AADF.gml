execute_code = function(){
var heard = memory_get("dialogue", "flower")
var heard2 = memory_get("dialogue", "flower2")
var choseoption1 = memory_get("dialogue", "choice1flower")
var choseoption2 = memory_get("dialogue", "choice2flower")
if !heard{
    	dialogue_start([
"* The first flower Digi picked for you.",
"* You've taken care of it ever since."]);
memory_flick("dialogue", "flower")
	
} else if !heard2 {

   	dialogue_start([
"* You start to wonder if Digi would like a blue flower...",
"* Colored after her hair...Her cute,{s(10)} interesting looking,{s(10)}{effect(1)}{speed(0.5)} beautiful{effect(0)}-{c}{speed(1)}* No, Jack, snap out of it!"]);
memory_flick("dialogue", "flower2")

} else if !choseoption1{

cutscene_create()

   	cutscene_dialogue([
"{char(digi, 0)}* Woah dude, your face is all red...", "{char(digi, 4)}* What, did you imagine me in a cute dress again?"]);

cutscene_choicer([
new text_typer_choice("No, I would never!"),
new text_typer_choice("...Yeah.")
], true, false)

		
cutscene_func(function(){


    		if global.temp_choice == 1 {
          
                                      cutscene_create()

    			cutscene_dialogue(["{char(digi, 23)}* Pfft...HAHAHAHAHAHA!", "{char(digi, 8)}* HAHAHA...Haha...ha...", "{char(digi, 10)}* Heh.", "{char(digi, 0)}* ...You're not...serious, are you?", "{char(digi, 1)}...Are you?", "{char(digi, 6)}* Jack? Jack, Hello? Were you actually picturing that?"], , true)
				
				cutscene_play()

memory_flick("dialogue", "choice2flower", true)

			}

    		if global.temp_choice == 0 {
                                    cutscene_create()

    			cutscene_dialogue("{char(digi, 10)}* Pfft...cornball.", , true)
		
		cutscene_play()
				}

memory_flick("dialogue", "choice1flower", true)

			})
	


cutscene_player_canmove(true)
cutscene_play()

} else if !choseoption2{
	




   	dialogue_start([
"{char(digi)}* So...uh, can we get going?", "{char(digi, 2)}* I don't want to spend more time being late than we have to."]);

	
} else {
	
   	dialogue_start([
"{char(digi, 19)}* ...I guess I could try on a dress...just for you, heh."]);
	
	
}

}