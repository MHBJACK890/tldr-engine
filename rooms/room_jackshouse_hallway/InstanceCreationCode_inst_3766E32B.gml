execute_code = function(){

var heard = memory_get("dialogue", "flower")

if !heard{
    	dialogue_start([
"* The first flower Digi picked for you.",
"* You've taken care of it ever since."]);
memory_flick("dialogue", "flower")
	
} else {
	
   	dialogue_start([
"* "]);

	
}

}