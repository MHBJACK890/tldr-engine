execute_code = function() {
    
var heard = memory_get("dialogue", "boxy")

if !heard{
    	dialogue_start([
"* Its Boxy!",
"* Your best friend. Your only friend.",
"* Appreciate Boxy, he loves you.",
"* He still doesn't talk. You gave him a mouth, but he doesn't use it.",
"* You wonder why...Maybe it's because he's a box.",
"* Maybe you're just imagining Boxy as something more.",
"* Maybe you could put that energy into yourself.",
"* You suddenly picture yourself as something more...",
"* You could have sworn you saw some creepy tall dude.",
"* You looked down at your hands, and they were grey.",
"* You then open your eyes and realize that's stupid.",
"* You you have places to be.",
"* Say bye to Boxy!"]);
memory_flick("dialogue", "boxy")
}else{
	
dialogue_start([
scr_text("It's a box with a smiley face."),
scr_text("You made this for a Halloween costume a few years ago...")
])
	
}

}