/// @desc init for the typer characters
function typer_chars_init()  {
    new typer_char_none().__initialize()
    new typer_char_susie().__initialize()
    new typer_char_susie_bangs().__initialize()
    new typer_char_digi().__initialize()
    new typer_char_zeek().__initialize()
	new typer_char_ralsei().__initialize()
    new typer_char_ralsei_hat().__initialize()
    new typer_char_noelle().__initialize()
    new typer_char_mike().__initialize()
    new typer_char_dean().__initialize()
    new typer_char_rai().__initialize()
}
/// @desc creates a struct with a typer character
function typer_char() constructor {
    name = "none" // the hash of the typer char
    face_sprite = noone // the face sprite
    
    face_create = function(_x, _y, _depth) {
        if !sprite_exists(face_sprite)
            return noone
        
        var inst = instance_create(o_text_face, _x, _y, _depth)
        inst.f_sprite = face_sprite
        
        return inst
    }
    
    font = undefined; // the font the character will use. can be a loc ID for a font or a reference to an asset (undefined will just not change the font)
    
    voice = snd_text // the voice sound (can be a callable, is fed the argument of the displayed characters)
    voice_pitch_calc = 1 // the pitch of the voice (could be either a function or a real number)
    voice_interrupt = false // whether to stop the voice sound every time a new blip is played
    voice_skip = 1 // every (how many?) frames to play the sound
    
    /// @desc initialize the typer char - add to the typer's char presets
    __initialize = method(self, function(typer) {
        struct_set(global.typer_chars, name, self)
    })
}

// -------------------- child constructors --------------------

function typer_char_none() : typer_char() constructor {
}

function typer_char_susie() : typer_char() constructor {
    name = "susie"
    
    face_sprite = spr_face_susie
    voice = snd_text_susie
}

function typer_char_rai() : typer_char() constructor {
    name = "rai"
    

    //voice = snd_text_digi_vari2
    voice = snd_text_rai
 
    voice_pitch_calc = function() {
        if irandom(2) == 2
            return 1 - random(.2)
        
        return 1
    }
}


function typer_char_digi() : typer_char() constructor {
    name = "digi"
    
    face_sprite = spr_face_digi
    //voice = snd_text_digi_vari2
    voice = snd_text_digi_vari1
 
    voice_pitch_calc = function() {
        if irandom(2) == 2
            return 1 - random(.2)
        
        return 1
    }
}


function typer_char_susie_bangs() : typer_char() constructor {
    name = "susie_bangs"
    
    face_sprite = spr_face_susie_bangs
    voice = snd_text_susie
}

function typer_char_zeek() : typer_char() constructor {
    name = "zeek"
    
    face_sprite = spr_face_zeek
    voice = snd_text_zeek
}
function typer_char_mike() : typer_char() constructor {
    name = "mike"
    
    face_sprite = spr_face_mike

}
function typer_char_dean() : typer_char() constructor {
    name = "dean"
    
    face_sprite = spr_face_dean

}

function typer_char_ralsei() : typer_char() constructor {
    name = "ralsei"
    
    face_sprite = spr_face_ralsei
    voice = snd_text_ralsei
}
function typer_char_ralsei_hat() : typer_char() constructor {
    name = "ralsei_hat"
    
    face_sprite = spr_face_ralsei_hat
    voice = snd_text_ralsei
}

function typer_char_noelle() : typer_char() constructor {
    name = "noelle"
    
    face_sprite = spr_face_noelle
    voice = snd_text_noelle
}

function ex_typer_jack() : typer_char() constructor {
    name = "jack"
    
    voice = snd_text_jack
    voice_skip = 3
    voice_pitch_calc = function() {
        if irandom(2) == 2
            return 1 - random(.2)
        
        return 1
    }
}