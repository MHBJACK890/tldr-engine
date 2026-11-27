event_inherited();

instance_destroy(o_enc_bullet_frank_exploding_flame);
cutscene_stop(current_cutscene);

var inst = enemy_struct.actor_id;
animate(inst.shake, 0, 20, "linear", inst, "shake");
inst.image_speed = 1;