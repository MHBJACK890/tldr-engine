/*draw_set_font(loc_font("main"));
draw_set_halign(fa_center);
draw_set_alpha(creditalpha);

for (i = 0; i < 8; i += 1) {
    draw_set_color(linecolor[i]);
    draw_text(320/2, 240/8 + (20 * i) + 50, string_hash_to_newline(line[i]));
}
draw_set_halign(fa_left);
*/

var xx = room_width/2;
var yy = room_height/8 + 50;
draw_set_font(loc_font("main"));
draw_set_halign(fa_left);

draw_set_color(c_white);
draw_set_alpha(creditalpha);
for (var i = 0; i < array_length(current_text); i++;)
{
	var t = current_text[i];
	var trimmed = t;
	for (var j = 0; j < string_length(trimmed); j++;)
	{
		if (string_char_at(trimmed, j+1) == "{")
	    {
	        var sub = string_copy(trimmed, j+1, string_length(trimmed) - j + 2);
	        var e = string_pos("}", sub);
        
	        if (e > 0)
	        {
	            trimmed = string_delete(trimmed, j, e);
	            j--;
	        }
	    }
	}
	xx = room_width/2 - string_width(trimmed)/2;
	for (var j = 0; j < string_length(t); j++;)
	{
		var c = string_char_at(t, j+1);
		var c1 = "";
		if j+1 < string_length(t)
			c1 = string_char_at(t, j+2);
		if c == "{"
		{
			var command_string = "";
			var timeout = 0;
			j++;
			while string_char_at(t, j+1) != "}" && j+1 <= string_length(t)
			{
				command_string += string_char_at(t, j+1);
				j++;
			}
			draw_set_color(string_to_color(command_string));
		}
		else
		{
			draw_text(xx, yy, c);
			xx += string_width(c);
		}
	}
	yy += 20;
}

if textalpha > 0 && is_string(lyric) && lyric != ""
{
	draw_set_halign(fa_center);
	draw_set_alpha(textalpha);
	draw_set_color(c_yellow);

	draw_text(room_width/2, room_height - 40, string_hash_to_newline(lyric));
}
draw_set_halign(fa_left);
draw_set_color(c_white);
draw_set_alpha(1);