con = 0;
timer = 0;
lyric = "";
textalpha = 1;
creditalpha = 1;
current_text = [];

song0 = mus_ch2_credits;

__create_text = function(text)
{
	if is_string(text)
		text = [text];
		
	for(var i = 0; i < array_length(text); i++;)
	{
		text[i] = string_replace_all(text[i], "\n", "\\n");
	}
	
	current_text = text;
}
