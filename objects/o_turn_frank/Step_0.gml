event_inherited()
var inst = enemy_struct.actor_id

if pattern == "explosions" { // explosions
    if timer > 0 {
        if timer % 60 == (enemy_index*20) % 60 {
            current_cutscene = cutscene_create()
            cutscene_set_variable(inst, "image_speed", 0)
            cutscene_set_variable(inst, "image_index", 3)
            
            cutscene_animate(0, 3, 10, "linear", inst, "shake")
            cutscene_sleep(15)
            
            cutscene_set_variable(inst, "image_index", 0)
            cutscene_animate(3, 0, 20, "linear", inst, "shake")
            
            cutscene_func(function(actor_inst) {
                var __flame = instance_create(o_enc_bullet_frank_exploding_flame, actor_inst.x, actor_inst.y - 20, DEPTH_ENCOUNTER.BULLETS_OUTSIDE)
                var targetx = o_enc_soul.x + random_range(-20, 30)
                var targety = o_enc_soul.y + random_range(5, 7) * choose(-1, 1)
                
                if targetx < o_enc_soul.x - o_enc_box.width/2 - 10 {
                    targety = o_enc_soul.y + random_range(-7, 7)
                }
                
                animate(__flame.x, targetx, 20, "cubic_out", __flame, "x")
                animate(__flame.y, targety, 20, "cubic_out", __flame, "y")
            }, [inst])
            cutscene_set_variable(inst, "image_speed", 1)
            
            cutscene_play()
        }
    }
}

__support_destroy_check();