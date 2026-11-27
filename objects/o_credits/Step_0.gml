timer ++

with(o_text_typer)
{
	if id != other.typer
		instance_destroy()
}

if (timer == 1) {
	music_play(song0, 0, false);
	__create_text([
		"CRYSTAL DIMENSIONS",
		"Demo Chapter " + string(global.chapter),
		"",
		"by Michael Bragg",
	])
}

if (timer == 100) {
	__create_text([
		"{gray}Main Artist, Animator & Cleanup",
		"(BG, Overworld, Battle)",
		"{w}",
		"That1RandomGamer",
		"TDP_158",
		"Gr0gNozzle",
	])
}

if (timer == 200) {
	__create_text([
		"{gray}Main Music Composers{w}",
		"Sodam0ist",
		"astorix",
		"Gr0gNozzle",
	])
}

if (timer == 300) {
	__create_text([
		"{gray}Programming Help",
		"{w}",
		"Zenkid10",
		"Samuke",
	])
}

if (timer == 400) {
	__create_text([
		"{gray}Concept and Promotional Art",
		"Digi Dark World Costume Design",
		"{w}",
		"vulfeorwulfe",
		"BobaTCafe",
	])
}

if (timer == 500) {
	textalpha = 1;
	__create_text([
		"{gray}Playtesting{w}",
		"Samuke",
		"TDP_158",
		"Jay",
		"Xay",
		"Anyone else I might have missed.",
	])
}

if (timer == 600) {
	creditalpha = 1;
	__create_text([
		"{gray}Cutscene Assistance{w}",
		"TDP_158",
		"Samuke",
		"",
		"{gray}Starman Shop Sprite",
		"Digi Character Design{w}",
		"Gr0gnozzle",
	])
}

if (timer == 700) {
	__create_text([
		"{gray}Commissioners{w}",
		"Scout S.",
		"Patriversal",
		"",
		"{gray}Engine Creators{w}",
		"tlDR Engine Team",
	])
}

if (timer == 800) {
	__create_text([
		"{gray}Logo Design{w}",
		"N1nten",
	])
}

if (timer == 900) {
	__create_text([
		"{gray}Special Thanks{w}",
		"Genzoverse Community",
		"Tomb community",
		"Draven and Phoenix",
		"BobaTCafe",
		"Zalinfo",
	])
}

if (timer == 1000) {
	__create_text([
		"Any Other Friends",
		"My Mother and Father",
		"My Brothers",
	])
}

if (timer == 1100) {
	__create_text([
	"And finally..."		
	
	])
}
if (timer == 1150) {
	__create_text([
	"You!",
	"Thanks for playing, friend!",
	
	])
}

if (timer >= 1150 && timer <= 1200) {
    creditalpha -= 0.02;
    textalpha -= 0.02;
}

if (timer >= 1400) {
	if timer == 1400 // don't make text every frame
	{
		creditalpha = 0;
		__create_text([
			"Seriously, it means a lot.",
			"I hope I get to release the rest sooner!",
			"Good day/night!",
			"To be continued",
			"in Chapter " + string(global.chapter+1)
		])
	}
    if (timer <= 1560 && creditalpha < 1) {
        creditalpha += 0.01;
    }
    if (timer >= 1560 && creditalpha > 0) {
        creditalpha -= 0.01;
    }
    textalpha -= 0.01;
}